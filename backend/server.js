const express = require('express');
const cors = require('cors');
const { initializeApp, cert } = require('firebase-admin/app');
const { getFirestore, FieldValue } = require('firebase-admin/firestore');

const serviceAccount = require('./serviceAccountKey.json');
initializeApp({
  credential: cert(serviceAccount)
});

const db = getFirestore();
const app = express();

app.use(cors());
app.use(express.json());

app.get('/words', async (req, res) => {
  try {
    const snapshot = await db.collection('vocabulary').get();
    const words = snapshot.docs.map(doc => ({
      id: doc.id,
      ...doc.data()
    }));
    return res.status(200).json(words);
  } catch (error) {
    console.error('Error fetching words:', error);
    return res.status(500).json({ error: 'Failed to fetch words.' });
  }
});

app.post('/words', async (req, res) => {
  try {
    const { word, meaning, translation } = req.body;

    const newWord = {
      word,
      meaning,
      translation,
      createdAt: FieldValue.serverTimestamp()
    };

    const docRef = await db.collection('vocabulary').add(newWord);
    return res.status(201).json({ id: docRef.id, ...newWord });
  } catch (error) {
    console.error('Error saving word:', error);
    return res.status(500).json({ error: 'Failed to save word.' });
  }
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`Server connected to Firebase and running on port ${PORT}`);
});