function json(data, init = {}) {
  const headers = new Headers(init.headers || {});
  headers.set("content-type", "application/json; charset=utf-8");
  headers.set("access-control-allow-origin", "*");
  headers.set("access-control-allow-methods", "GET,POST,OPTIONS");
  headers.set("access-control-allow-headers", "Content-Type, Authorization");
  return new Response(JSON.stringify(data, null, 2), {
    ...init,
    headers,
  });
}

function sanitizeFilename(name) {
  return (name || "file")
    .replace(/[^a-zA-Z0-9._-]/g, "_")
    .replace(/_+/g, "_")
    .slice(0, 120);
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const build = "2026-04-15-r2-upload-v2";

    if (request.method === "OPTIONS") {
      return new Response(null, {
        status: 204,
        headers: {
          "access-control-allow-origin": "*",
          "access-control-allow-methods": "GET,POST,OPTIONS",
          "access-control-allow-headers": "Content-Type, Authorization",
        },
      });
    }

    if (request.method === "GET" && url.pathname === "/") {
      return json({
        ok: true,
        service: "marketingpro-media-worker",
        message: "Cloudflare Worker deployed successfully.",
        build,
        endpoints: {
          health: "/health",
          upload: "/upload",
        },
      });
    }

    if (request.method === "GET" && url.pathname === "/health") {
      return json({
        ok: true,
        status: "healthy",
        build,
        timestamp: new Date().toISOString(),
      });
    }

    if (request.method === "POST" && url.pathname === "/upload") {
      try {
        const formData = await request.formData();
        const file = formData.get("file");
        const folder = String(formData.get("folder") || "uploads");

        if (!(file instanceof File)) {
          return json(
            {
              ok: false,
              error: "Send multipart/form-data with a file field named 'file'.",
            },
            { status: 400 }
          );
        }

        const now = new Date();
        const safeName = sanitizeFilename(file.name);
        const key = [
          folder.replace(/^\/+|\/+$/g, "") || "uploads",
          `${now.getUTCFullYear()}`,
          `${String(now.getUTCMonth() + 1).padStart(2, "0")}`,
          `${Date.now()}-${safeName}`,
        ].join("/");

        await env.MEDIA_BUCKET.put(key, file.stream(), {
          httpMetadata: {
            contentType: file.type || "application/octet-stream",
          },
        });

        const publicUrl = `${env.PUBLIC_BUCKET_URL}/${key}`;

        return json({
          ok: true,
          build,
          key,
          filename: file.name,
          contentType: file.type || "application/octet-stream",
          size: file.size,
          url: publicUrl,
        });
      } catch (error) {
        return json(
          {
            ok: false,
            error: "Upload failed.",
            details: String(error && error.message ? error.message : error),
          },
          { status: 500 }
        );
      }
    }

    return json(
      {
        ok: false,
        error: "Not found",
      },
      { status: 404 }
    );
  },
};
