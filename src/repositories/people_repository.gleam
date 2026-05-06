import repositories/runner
import repositories/connection
import wisp_erp_api/sql

pub type PeopleRepository {

  	PeopleRepository(db: connection.Db)

}

pub fn new(db: connection.Db) {
	
	PeopleRepository(db)

}

pub fn get_all(repo: PeopleRepository) {

	let #(sql_str, params, decoder) = sql.company()
  	runner.run(repo.db, sql_str, params, decoder)

}