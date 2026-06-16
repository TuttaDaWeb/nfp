const prisma = require('../util/db')

const Entity = {
    getAllEntity: async () => {
        return await prisma.entity.findMany()
    },
    createNewEntity: async (data) => {
        return await prisma.entity.create({
            data: {
                name: data.name,
                email: data.email,
                ie: data.ie,
                im: data.im,
                cnpjCpf: data.cnpjCpf,
                tradeName: data.tradeName,
                phone: data.phone,
                street: data.street,
                number: data.number,
                complement: data.complement,
                cityCode: data.cityCode,
                cityName: data.cityName,
                state: data.state,
                emittedInvoices: data.Issuer,
                receivedInvoices: data.Recipient
            }
        })
    }
}