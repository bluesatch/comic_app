const express = require('express')
const server = express()
const helmet = require('helmet')
const cors = require('cors')
const router = require('./app/routes/router')
require('dotenv').config()
const port = process.env.PORT || 3000

server.use(helmet()).use(cors).use(express.json()).use(express.urlencoded({ extended: true}))

server.use('/', router)

server.listen(port, ()=> console.log(`Port ${port} is up, up, and away at http://localhost:${port}`))