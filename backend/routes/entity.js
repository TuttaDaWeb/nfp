const express = require('express')

const router = express.Router()

const userControllers = require('./../controllers/entity')

router.get('/', userControllers.testResponse)

module.exports = router