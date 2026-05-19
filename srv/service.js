const cds = require("@sap/cds");

module.exports = (async srv => {
    let db = await cds.connect.to('API_SALES_QUOTATION_SRV');
    let { A_SalesQuotation } = srv.entities;

    srv.on("READ", A_SalesQuotation, async (req) => {
        return db.run(req.query);
    });

});