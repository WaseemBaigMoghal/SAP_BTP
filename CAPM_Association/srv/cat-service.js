const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    const { Authors, Books } = this.entities;

    this.after('READ', Authors, async (authors, req) => {

        if (!authors) return;

        const data = Array.isArray(authors) ? authors : [authors];

        // Read all books
        const books = await SELECT.from(Books);

        // Count books for each author
        for (const author of data) {
            author.TotalBooks = books.filter(
                b => b.author_ID === author.ID
            ).length;
        }

    });

});