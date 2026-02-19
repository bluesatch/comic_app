const queryAction = (obj, e, r, t)=> {

    if (!e) {
        if (r.length === 1) {
            obj.json(...r)
        } else {
            obj.json(r)
        }
    } else {
        console.error(`Error finding data: ${e}`)
        obj.json({
            "message": 'error',
            "table": `${t}`,
            'error': e
        })
    }
}

module.exports = {
    queryAction
}