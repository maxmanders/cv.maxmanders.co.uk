# maxmanders/cv.maxmanders.co.uk

This is the source for https://cv.maxmanders.co.uk, a static site hosting my resume / curriculum vitae: built using
[Hugo](https://gohugo.io); deployed using GitHub actions; and hosted using a combination of AWS technologies (CloudFront;
S3; Route53).

Run `just` to list the local development recipes.

The PDF version of the CV, at https://cv.maxmanders.co.uk/pdf, is printed from the site with headless Chrome using the
print stylesheet, every time CI builds the site. Run `just pdf` to print it locally.
