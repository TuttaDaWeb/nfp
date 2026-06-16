const express = require("express")
const cors = require("cors")
const bodyParser = require("body-parser")
const routes = require('./routes/entity')
require('dotenv').config()

const app = express()

app.use(cors({
    origin: "http://localhost:5173",
    allowedHeaders: ['Content-Type', 'Authorization'],
}))

app.use(express.urlencoded())

app.use(routes)

app.listen(process.env.PORT, (err) => {
    if(err){
        console.log('Something went wrong')
    }
    console.log(`Server running at ${process.env.PORT}`)
})