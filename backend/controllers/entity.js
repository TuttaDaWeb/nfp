const EntityModel = require('./../models/entity')

exports.testResponse = (req, res, next) => {
    res.json({ res: 'Hello React, Im Nodejs' })
}