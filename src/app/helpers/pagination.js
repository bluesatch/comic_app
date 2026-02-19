const pagination =(obj)=> {

    // * empty object; store results in results
    let results = {}

    // * query == obj.query || {}
    const query = obj.query ? obj.query : {}

    let page = parseInt(query.page) || 1
    let limit = parseInt(query.limit) || 4

    const startIdx = (page - 1) * limit 
    const endIdx = page * limit

    results = {
        page,
        limit,
        startIdx,
        endIdx
    }

    return results

}

/**
 * 
 * Array to store data for pagination
 */

const buildPageArr =(arr, arr2, start, end, page)=> {

    let results = {}

    for (let i = start; i < end; i++) {
        if (arr[i] != undefined) {
            arr2 = [...arr2, arr[i]]
        }
    }

    const prev = page > 1 ? page - 1 : null
    const next = end >= arr.length ? null : page + 1

    results = {
        arr: arr2,
        prev, 
        next
    }

    return results
}

module.exports = {
    pagination
}