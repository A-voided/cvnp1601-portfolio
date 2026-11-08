Week 11 Troubleshooting Narrative

The analysis could have been wrong if I missed log
entries or pulled the wrong AWK field.

I first checked the SSH journal and auth.log to see
where the failed login attempts were recorded.

I tried using grep and awk to find failed attempts
and pull out the source IP addresses.

I fixed the pipeline by searching for "from" and
printing the field after it, then using sort before
uniq -c to group matching IP addresses.

I verified the results by comparing the working
pipeline with the broken one and confirmed there
were 18 failed password events.

The security impact is that missing log entries or
incorrect counts could make suspicious login
activity look less serious than it really is.
