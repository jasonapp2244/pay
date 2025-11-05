// functions/index.js
const functions = require("firebase-functions");
const admin = require("firebase-admin");
require("dotenv").config();
admin.initializeApp();

const stripe = require("stripe")(process.env.STRIPE_SECRET);
exports.createPaymentIntent = functions.https.onRequest(async (req, res) => {
    try {
        // Expect JSON with { amount, currency } from client
        const { amount, currency = "usd" } = req.body;

        // Create PaymentIntent on server
        const paymentIntent = await stripe.paymentIntents.create({
            amount,         // amount in smallest currency unit (e.g. cents)
            currency,
            // optionally attach metadata, customer, etc.
        });

        return res.status(200).send({ clientSecret: paymentIntent.client_secret });
    } catch (err) {
        console.error(err);
        return res.status(500).send({ error: err.message });
    }
});
