const router = require('express').Router()
require('dotenv').config()

const PORT = process.env.PORT

router.get('/', (req, res)=> {
    res.send('Comic App by Derrick & Satch')
})

// * Root Route
router.get('/api', (req, res)=> {
    res.json({
        'Users': `http://localhost:${PORT}/api/users`
    })
})

router.use('/api/users', require('./api/userRoutes'))

module.exports = router