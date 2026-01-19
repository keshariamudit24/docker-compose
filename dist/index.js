import express from 'express';
import { PrismaClient } from '@prisma/client';
const app = express();
const client = new PrismaClient();
app.use(express.json());
app.get("/read", async (req, res) => {
    const data = await client.user.findMany();
    res.json({
        "msg": "read operation",
        "data": data
    });
});
app.listen(3000);
//# sourceMappingURL=index.js.map