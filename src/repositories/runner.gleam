import shork
import gleam/list
import gleam/dynamic/decode
import parrot/dev
import repositories/connection

pub fn run(
	db: connection.Db,
	sql: String,
	params: List(dev.Param),
	decoder: decode.Decoder(a),
) -> Result(List(a), Nil) {

	let result = sql
		|> shork.query()
		|> shork.returning(decoder)
		|> list.fold(params, _, fn(acc, param) {
			shork.parameter(acc, parrot_to_shork(param))
		})
		|> shork.execute(db.conn)

	case result {
		Ok(shork.Returned(_cols, rows)) -> Ok(rows)
		Error(_) -> Error(Nil)
	}

}

fn parrot_to_shork(param: dev.Param) {
	case param {
		dev.ParamBool(x) -> shork.bool(x)
		dev.ParamFloat(x) -> shork.float(x)
		dev.ParamInt(x) -> shork.int(x)
		dev.ParamString(x) -> shork.text(x)
		dev.ParamNullable(_) ->
			panic as "nullable not supported yet"
		dev.ParamList(_) ->
			panic as "list not supported"
		dev.ParamBitArray(_) ->
			panic as "bitarray not supported"
		dev.ParamDate(_) ->
			panic as "date not implemented"
		dev.ParamTimestamp(_) ->
			panic as "timestamp not implemented"
		dev.ParamDynamic(_) ->
			panic as "dynamic not implemented"
	}
}