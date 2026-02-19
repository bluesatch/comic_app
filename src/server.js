const express = require('express')
const app = express()
const helmet = require('helmet')
const cors = require('cors')
const router = require('./app/routes/router')
require('dotenv').config()

app.use(helmet())
app.use(cors())
app.use(express.json())
app.use(express.urlencoded({ extended: true}))

app.use('/', router)


const PORT = process.env.PORT || 3001
app.listen(PORT, ()=> console.log(`Port is running at http://localhost:${PORT}`))