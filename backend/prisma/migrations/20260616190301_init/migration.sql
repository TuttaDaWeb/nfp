-- CreateEnum
CREATE TYPE "InvoiceStatus" AS ENUM ('RPS', 'EMITTED', 'CANCELLED', 'ERROR');

-- CreateEnum
CREATE TYPE "TaxRegime" AS ENUM ('IMUNE', 'ISENTO', 'SIMPLES', 'NORMAL');

-- CreateTable
CREATE TABLE "entities" (
    "id" TEXT NOT NULL,
    "cnpj_cpf" TEXT NOT NULL,
    "inscricao_estadual" TEXT,
    "inscricao_municipal" TEXT,
    "name" TEXT NOT NULL,
    "nome_fantasia" TEXT,
    "email" TEXT NOT NULL,
    "phone" TEXT,
    "regime_tributario" "TaxRegime" NOT NULL DEFAULT 'IMUNE',
    "street" TEXT NOT NULL,
    "number" TEXT NOT NULL,
    "complement" TEXT,
    "neighborhood" TEXT NOT NULL,
    "codigo_municipio" TEXT NOT NULL,
    "nome_municipio" TEXT NOT NULL,
    "state" TEXT NOT NULL DEFAULT 'SP',
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "entities_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "invoices" (
    "id" TEXT NOT NULL,
    "numero_nota" INTEGER,
    "serie" INTEGER NOT NULL DEFAULT 1,
    "chave_de_acesso" TEXT,
    "numero_rps" INTEGER,
    "status" "InvoiceStatus" NOT NULL DEFAULT 'RPS',
    "issuer_id" TEXT NOT NULL,
    "recipient_id" TEXT NOT NULL,
    "valor_bruto" DECIMAL(10,2) NOT NULL,
    "valor_desconto" DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    "valor_liquido" DECIMAL(10,2) NOT NULL,
    "aliquota" DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    "valor_imposto" DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    "xml_envio" TEXT,
    "xml_retorno" TEXT,
    "mensagem_sefaz" TEXT,
    "data_emissao" TIMESTAMP(3),
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "invoices_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "invoice_items" (
    "id" TEXT NOT NULL,
    "invoice_id" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "sku" TEXT,
    "quantidade" DECIMAL(10,3) NOT NULL,
    "valor_unitario" DECIMAL(10,2) NOT NULL,
    "valor_total" DECIMAL(10,2) NOT NULL,

    CONSTRAINT "invoice_items_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "entities_cnpj_cpf_key" ON "entities"("cnpj_cpf");

-- CreateIndex
CREATE UNIQUE INDEX "invoices_chave_de_acesso_key" ON "invoices"("chave_de_acesso");

-- CreateIndex
CREATE INDEX "invoices_chave_de_acesso_idx" ON "invoices"("chave_de_acesso");

-- CreateIndex
CREATE INDEX "invoices_status_idx" ON "invoices"("status");

-- AddForeignKey
ALTER TABLE "invoices" ADD CONSTRAINT "invoices_issuer_id_fkey" FOREIGN KEY ("issuer_id") REFERENCES "entities"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "invoices" ADD CONSTRAINT "invoices_recipient_id_fkey" FOREIGN KEY ("recipient_id") REFERENCES "entities"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "invoice_items" ADD CONSTRAINT "invoice_items_invoice_id_fkey" FOREIGN KEY ("invoice_id") REFERENCES "invoices"("id") ON DELETE CASCADE ON UPDATE CASCADE;
