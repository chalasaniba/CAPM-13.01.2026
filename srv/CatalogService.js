const cds = require('@sap/cds');
const { UPDATE, SELECT } = cds.ql;

module.exports = async function() {

    // Step 1: get the object of our odata entities
    const { EmployeesSet, POs } = this.entities;

    // Demo change
    // Step 2: Define generic handler for validation
    this.before('UPDATE', EmployeesSet, (req) => {
        console.log("Updating employee with salary: " + req.data.SALARYAMOUNT);
        if(parseFloat(req.data.SALARYAMOUNT) >= 1000000) {
            req.reject(400, "Salary amount must be less than 1 MILLION FOR EMPLOYEE");
        }
    });

    this.on('boost', POs, async (req) => {
        try {
            // req.params[0] is an object like { NODE_KEY: '...' }
            const keys = req.params[0];
            console.log("Hey Amigo, Your Purchase order with id " + keys.NODE_KEY + " will be boosted");
            await UPDATE(POs).with({
                GROSS_AMOUNT: { '+=': 20000 },
                NOTE: 'BOOSTED!!'
            }).where(keys);  // Pass the keys object directly
            return { message: "Boosted successfully!" };
        } catch (error) {
            console.log("Error in boost:", error);
            return "Error: " + error.toString();
        }
    });

    // Unbound function - no entity specified
    this.on('largestOrder', async (req) => {
        try {
            // SELECT * UPTO 1 ROW FROM dbtab ORDER BY GROSS_AMOUNT desc
            const reply = await SELECT.from(POs).orderBy({ GROSS_AMOUNT: 'desc' }).limit(2);
            return reply;
        } catch (error) {
            console.log("Error in largestOrder:", error);
            return "Error: " + error.toString();
        }
    });

}
