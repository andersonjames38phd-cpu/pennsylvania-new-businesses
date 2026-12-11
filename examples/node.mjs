// Pennsylvania New Business Registrations - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New LLCs in Allegheny County this week
const run = await client.actor('Turboextract/pennsylvania-new-businesses').call({
    "registeredWithinDays": 7,
    "counties": [
        "Allegheny"
    ],
    "entityTypes": [
        "limited liability"
    ],
    "maxResults": 500
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.businessName, item.county, item.registrationDate);
}
