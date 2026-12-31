# Security

blood-ebook is pre-1.0 and still in development. If you find a
security problem, please report it privately by email to
[contact@rezhajulio.id](mailto:contact@rezhajulio.id). Please do not
open a public issue for a vulnerability that is not yet fixed.

Please include the version or commit you used, and a sample EPUB or
CBZ file, or code, that reproduces the problem. That makes it much
easier to confirm and fix.

In scope are problems caused by a hostile EPUB or CBZ file: crashes,
stalls, excessive memory use, reads of the wrong path, and handling
that treats an encrypted book as readable when it should be refused.
The SHA-1 and MD5 use in `fonts.blood` exists only to unscramble
EPUB fonts, as those formats require, and protects no secrets.

Only the latest release gets fixes. Older pre-1.0 releases will not
be patched. There is no response-time promise and no bounty.
