const con = require('../../../config/dbconfig')
const { queryAction } = require('../../helpers/queryAction')


const daoCommon = {
    
    findAll: (res, table)=> {

        con.execute(
            `SELECT * FROM ${table};`,
            (error, rows)=> {
                queryAction(res, error, rows, table)
            }
        )
    },

    findById: (res, table, id)=> {
        con.execute(
            `SELECT * FROM ${table} WHERE ${table}_id = ${id};`,
            (error, rows)=> {
                queryAction(res, error, rows, table)
            }
        )
    },

    sort: (req, res, table)=> {
        
    }
}

module.exports = daoCommon