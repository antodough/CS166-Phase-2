# Food and Nutrition

Login and start db. Replace `your_netid` with your username.

```bash
ssh your_netid@cs166.cs.ucr.edu
cs166_db_start
cs166_db_status
```

Download and extract the repo as `FinalPhase2`. In a separate local terminal, from the folder containing it:

```bash
scp -r FinalPhase2 your_netid@cs166.cs.ucr.edu:~/
```

Back on the server:

```bash
cd ~/FinalPhase2
```

First-time setup only. Skip this if the project database is already populated.

```bash
createdb -h localhost -p $PGPORT $USER'_phase2_test_DB'
cs166_psql $USER'_phase2_test_DB' < sql/setup.sql
```

Check the data and run:

```bash
cs166_psql $USER'_phase2_test_DB' < sql/check_sample_data.sql
source run.sh
```

Choose a menu number and follow the prompts. Enter `0` to exit.

Run the tests on the supplied sample data:

```bash
source test.sh
```

Run the indexing measurements:

```bash
source measure.sh
```

The execution plans and times are saved in `performance_results`. Each run replaces the file.

Once done with everything, make sure to stop the db.

```bash
cs166_db_stop
```
