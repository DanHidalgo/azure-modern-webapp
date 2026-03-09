const express = require("express")
const { MongoClient } = require("mongodb")

const app = express()

const uri = process.env.MONGODB_URI

let client

async function connect() {
  client = new MongoClient(uri)
  await client.connect()
}

app.get("/", async (req,res)=>{
  res.json({
    status:"API running",
    database:"MongoDB Atlas connected"
  })
})

connect().then(()=>{
  app.listen(3000,()=>{
    console.log("Server running")
  })
})