# Troubleshooting Narrative

What went wrong:Using the example /home/student/ path in
  crontab would have failed on my system. Also, running
  tail -80 ~/reports/health_*.log threw an invalid option error
  once multiple report files existed.

Evidence checked first: I checked crontab -l to verify my
  script paths and PATH line. I also checked ls -la ~/reports for
  new files and health_cron.log for errors.

What I tried:I tested the script on a two-minute cron
  schedule (*/2 * * * *) using /home/james/ and adjusted my tail
  command syntax.

What fixed it:Setting the crontab path to /home/james/ and
  using tail -n 80 ~/reports/health_*.log fixed the error. I then
  changed the schedule to 0 6 * * *.

How I verified it:I confirmed health_cron.log was empty,
  checked all report sections with grep and tail -n 80, and
  verified the final schedule with crontab -l.

Security/reliability impact:Using exact paths, a valid
  PATH line, and chmod 700 permissions prevents silent cron
  failures and keeps open port data private.
