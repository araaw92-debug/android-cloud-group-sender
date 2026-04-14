
var config = {
    evo_server: "https://evoapi.exemple.com/",
	debug: false,
	extended_functions: true,
	save_files: true,
	prefix: 'sp8',
	frontend: 'http://localhost/wappbuzz',
	redis: '',
	port: 7708,
	default_openai_key: '',
	time_to_reset: 120,
	database: {
		connectionLimit: 500,
		host: "localhost",
		user: "root",
		password: "",
		database: "wappbuzz",
		charset: "utf8mb4",
		debug: false,
		waitForConnections: true,
		multipleStatements: true
	},
	cors: {
		origin: '*',
		optionsSuccessStatus: 200
	}
}
module.exports = config; 

//Wappbuzz Version: 6.0.5
