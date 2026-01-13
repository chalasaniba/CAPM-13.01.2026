const cds = require("@sap/cds");
const { employees } = cds.entities('krish.db.master');
const { SELECT, INSERT, UPDATE, DELETE } = cds.ql;

const mysrvdemo = function(srv) {

  //  const { ReadEmployeeSrv, InsertEmployeeSrv, UpdateEmployeeSrv, DeleteEmployeeSrv } = srv.entities;

    srv.on("READ", "ReadEmployeeSrv", async (req) => { 
        var results = [];
// Exzample 1: hardcoded data
        // results.push({
        //     "ID": "02BD2137-0890-1EEA-A6C2-BB55C19787FB",
        //     "NAMEFIRST": "Mahdur prasadh",
        //     "NAMELAST": "Chalasani"
        // });
// example 2: use select/read on DB table
        // results = await cds.tx(req).run(SELECT.from(employees)
        // .limit(10).where({"NAMEFIRST": "Susan"}));

        // example 3: caller will pass the condition like ID
        // to test this in tester.http, use: /ReadEmployeeSrv(ID=<guid>)
        var whereCondition = req.data;
        console.log("Where condition:", JSON.stringify(whereCondition));        
        
        if (whereCondition.hasOwnProperty("ID")) {
            results = await SELECT.from(employees).limit(10).where(whereCondition);
        } else {
            results = await SELECT.from(employees).limit(1);
        }

        return results;
    });

    // create
    srv.on("CREATE", "InsertEmployeeSrv", async (req, res) => {
        var newEmployee = req.data;
        console.log("New employee:", JSON.stringify(newEmployee));
        var results = await INSERT.into(employees).entries(newEmployee);
        return newEmployee;
    });

    // update
    srv.on("UPDATE", "UpdateEmployeeSrv", async (req, res) => {
        var updatedEmployee = req.data;
        console.log("Updated employee:", JSON.stringify(updatedEmployee));
        // Only match by ID, update the rest of the fields
        var results = await UPDATE(employees).set(updatedEmployee).where(updatedEmployee);
        return updatedEmployee;
    });

    //delete
    srv.on("DELETE", "DeleteEmployeeSrv", async (req,res) => {
        var results = [];
        var deletedEmployee = req.data;
        console.log("Deleted employee:", JSON.stringify(deletedEmployee));
        results = await DELETE(employees).where(deletedEmployee);
        return results;
    });

};

module.exports = mysrvdemo;

