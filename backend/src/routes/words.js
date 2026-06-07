const express = require('express');
const router = express.Router();
const { getDb } = require('../services/firebase');

const COLLECTION = 'words';

/**
 * GET /words
 * Returns all vocabulary words ordered by creation date (newest first).
 */
router.get('/', async (req, res) => {
  try {
    const db = getDb();
    const snapshot = await db
      .collection(COLLECTION)
      .orderBy('createdAt', 'desc')
      .get();

    const words = snapshot.docs.map((doc) => ({
      id: doc.id,
      ...doc.data(),
      // Serialize Firestore Timestamp to ISO string
      createdAt: doc.data().createdAt?.toDate?.()?.toISOString() ?? null,
    }));

    res.json({
      success: true,
      count: words.length,
      data: words,
    });
  } catch (error) {
    console.error('GET /words error:', error);
    res.status(500).json({ success: false, error: 'Failed to fetch words' });
  }
});

/**
 * POST /words
 * Creates a new vocabulary word.
 * Body: { word: string, meaning: string, translation: string }
 */
router.post('/', async (req, res) => {
  try {
    const { word, meaning, translation } = req.body;

    // Validation
    const missing = [];
    if (!word?.trim()) missing.push('word');
    if (!meaning?.trim()) missing.push('meaning');
    if (!translation?.trim()) missing.push('translation');

    if (missing.length > 0) {
      return res.status(400).json({
        success: false,
        error: `Missing required fields: ${missing.join(', ')}`,
      });
    }

    const db = getDb();
    const docRef = await db.collection(COLLECTION).add({
      word: word.trim(),
      meaning: meaning.trim(),
      translation: translation.trim(),
      createdAt: new Date(),
    });

    const newDoc = await docRef.get();

    res.status(201).json({
      success: true,
      data: {
        id: docRef.id,
        ...newDoc.data(),
        createdAt: newDoc.data().createdAt?.toDate?.()?.toISOString() ?? null,
      },
    });
  } catch (error) {
    console.error('POST /words error:', error);
    res.status(500).json({ success: false, error: 'Failed to create word' });
  }
});

/**
 * DELETE /words/:id
 * Deletes a vocabulary word by ID.
 */
router.delete('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const db = getDb();
    const docRef = db.collection(COLLECTION).doc(id);
    const doc = await docRef.get();

    if (!doc.exists) {
      return res.status(404).json({ success: false, error: 'Word not found' });
    }

    await docRef.delete();
    res.json({ success: true, message: 'Word deleted successfully' });
  } catch (error) {
    console.error('DELETE /words/:id error:', error);
    res.status(500).json({ success: false, error: 'Failed to delete word' });
  }
});

module.exports = router;
