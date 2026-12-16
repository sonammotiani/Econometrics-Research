/* Environment setup only: stands in for the Z:/Citrix/Downloads/SAS/EC*.dat
   Statistics Canada files, which are not in the repository. Each fileref is
   filled with a few fixed-width mock records; the data steps below are the
   repository's own, unchanged. */
libname Sonam (work);

%macro mockfiles;
  %do yr = 1996 %to 2010;
    filename ec&yr.pr temp;
    filename ec&yr.cf temp;
    data _null_;
      length rec $ 600;
      file ec&yr.pr;
      do i = 1 to 5;
        rec = put(&yr,4.) || put(i,z3.) || put(&yr,4.) || repeat('1', 590);
        put rec;
      end;
    run;
    data _null_;
      length rec $ 60;
      file ec&yr.cf;
      do i = 1 to 5;
        rec = put(&yr,4.) || put(i,z3.) || put(&yr,4.) || repeat('1', 44);
        put rec;
      end;
    run;
  %end;
%mend;
%mockfiles;

/* ---- from files/readingfile.sas, lines 79-525 ---- */
data Sonam.ec1996pr;
    infile ec1996pr;
    input 
	@40 ECSEX99 $1.
@41 MARST26 $2.
@68 ML04V28 $2.
@76 ML08V28 $2.
@178 EARNG42 8.
@50 PVREG25 $2.
@386 HLEVEG18 $2.
@37 ECAGE26 3.
@23 ICSWT26 10.
@1 YEAR99 4.
@5 PUCPID26  7.
@12 PUCHID25  7.
@19 D31FAM26  2.
@21 D31CF26  2.
		
      ;
run;

data Sonam.ec1996cf;
    infile ec1996cf;
    input 
@33 AGYFM46 3.
@1 YEAR99 4.
@5 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;

data Sonam.ec1997pr;
    infile ec1997pr;
    input 
	@40 ECSEX99 $1.
@41 MARST26 $2.
@68 ML04V28 $2.
@76 ML08V28 $2.
@178 EARNG42 8.
@50 PVREG25 $2.
@386 HLEVEG18 $2.
@37 ECAGE26 3.
@23 ICSWT26 10.
@1 YEAR99 4.
@5 PUCPID26  7.
@12 PUCHID25  7.
@19 D31FAM26  2.
@21 D31CF26  2.;
		
run;
data Sonam.ec1997cf;
    infile ec1997cf;
    input 
@33 AGYFM46 3.
@1 YEAR99 4.
@5 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.

      ;
run;

data Sonam.ec1998pr;
infile ec1998pr;
    input 
@40 ECSEX99 $1.
@41 MARST26 $2. 
@68 ML04V28 $2.
@76 ML08V28 $2.
@179 EARNG42 8.
@50 PVREG25 $2.
@387 HLEVEG18 $2.
@37 ECAGE26 3.
@23 ICSWT26 10.
@1 YEAR99 4.
@5 PUCPID26  7.
@12 PUCHID25  7.
@19 D31FAM26  2.
@21 D31CF26  2.;

run;
data Sonam.ec1998cf;
    infile ec1998cf;
    input 
@33 AGYFM46 3.
@1 YEAR99 4.
@5 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec1999pr;
infile ec1999pr;
    input 
	@40 ECSEX99 $1.
@41 MARST26 $2.
@66 ML04V28 $2.
@74 ML08V28 $2.
@174 EARNG42 8.
@47 PVREG25 $2.
@470 HLEVEG18 $2.
@37 ECAGE26 3.
@23 ICSWT26 10.
@1 YEAR99 4.
@5 PUCPID26  7.
@12 PUCHID25  7.
@19 D31FAM26  2.
@21 D31CF26  2.;

run;
data Sonam.ec1999cf;
infile ec1999cf;
    input 
@33 AGYFM46 3.
@1 YEAR99 4.
@5 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec2000pr;
infile ec2000pr;
    input 
	@40 ECSEX99 $1.
@41 MARST26 $2.
@66 ML04V28 $2.
@74 ML08V28 $2.
@174 EARNG42 8.
@47 PVREG25 $2.
@470 HLEVEG18 $2.
@37 ECAGE26 3.
@23 ICSWT26 10.
@1 YEAR99 4.
@5 PUCPID26  7.
@12 PUCHID25  7.
@19 D31FAM26  2.
@21 D31CF26  2.;

run;
data Sonam.ec2000cf;
infile ec2000cf;
    input 
@33 AGYFM46 3.
@1 YEAR99 4.
@5 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec2001pr;
infile ec2001pr;
    input 
	@36 ECSEX99 $1.
@41 MARST26 $2.
@66 ML04V28 $2.
@74 ML08V28 $2.
@230 EARNG42 8.
@47 PVREG25 $2.
@464 HLEVEG18 $2.
@33 ECAGE26 3.
@23 ICSWT26 10.
@19 YEAR99 4.
@1 PUCPID26  7.
@8 PUCHID25  7.
@15 D31FAM26  2.
@17 D31CF26  2.;

run;
data Sonam.ec2001cf;
infile ec2001cf;
    input 
@34 AGYFM46 3.
@8 YEAR99 4.
@1 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec2002pr;
infile ec2002pr;
    input 
@36 ECSEX99 $1.
@41 MARST26 $2.
@68 ML04V28 $2.
@76 ML08V28 $2.
@232 EARNG42 8.
@47 PVREG25 $2.
@466 HLEVEG18 $2.
@33 ECAGE26 3.
@23 ICSWT26 10.
@19 YEAR99 4.
@1 PUCPID26  7.
@8 PUCHID25  7.
@15 D31FAM26  2.
@17 D31CF26  2.;

run;
data Sonam.ec2002cf;
infile ec2002cf;
    input
	@34 AGYFM46 3.
	@8 YEAR99 4.
@1 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec2003pr;
infile ec2003pr;
    input 
@36 ECSEX99 $1.
@41 MARST26 $2.
@68 ML04V28 $2.
@76 ML08V28 $2.
@232 EARNG42 8.
@47 PVREG25 $2.
@466 HLEVEG18 $2.
@33 ECAGE26 3.
@23 ICSWT26 10.
@19 YEAR99 4.
@1 PUCPID26  7.
@8 PUCHID25  7.
@15 D31FAM26  2.
@17 D31CF26  2.;

run;
data Sonam.ec2003cf;
infile ec2003cf;
    input
	@34 AGYFM46 3.
	@8 YEAR99 4.
@1 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec2004pr;
infile ec2004pr;
    input 
@36 ECSEX99 $1.
@41 MARST26 $2.
@68 ML04V28 $2.
@76 ML08V28 $2.
@232 EARNG42 8.
@47 PVREG25 $2.
@466 HLEVEG18 $2.
@33 ECAGE26 3.
@23 ICSWT26 10.
@19 YEAR99 4.
@1 PUCPID26  7.
@8 PUCHID25  7.
@15 D31FAM26  2.
@17 D31CF26  2.;

run;
data Sonam.ec2004cf;
infile ec2004cf;
    input
	@34 AGYFM46 3.
	@8 YEAR99 4.
@1 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec2005pr;
infile ec2005pr;
    input 
@36 ECSEX99 $1.
@41 MARST26 $2.
@68 ML04V28 $2.
@76 ML08V28 $2.
@232 EARNG42 8.
@47 PVREG25 $2.
@466 HLEVEG18 $2.
@33 ECAGE26 3.
@23 ICSWT26 10.
@19 YEAR99 4.
@1 PUCPID26  7.
@8 PUCHID25  7.
@15 D31FAM26  2.
@17 D31CF26  2.;

run;
data Sonam.ec2005cf;
infile ec2005cf;
    input
	@34 AGYFM46 3.
	@8 YEAR99 4.
@1 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec2006pr;
infile ec2006pr;
    input 
	@36 ECSEX99 $1.
@41 MARST26 $2.
@68 ML04V28 $2.
@76 ML08V28 $2.
@232 EARNG42 8.
@47 PVREG25 $2.
@474 HLEVEG18 $2.
@33 ECAGE26 3.
@23 ICSWT26 10.
@19 YEAR99 4.
@1 PUCPID26  7.
@8 PUCHID25  7.
@15 D31FAM26  2.
@17 D31CF26  2.;

run;
data Sonam.ec2006cf;
infile ec2006cf;
    input 
	@34 AGYFM46 3.
	@8 YEAR99 4.
@1 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec2007pr;
infile ec2007pr;
    input 
	@36 ECSEX99 $1.
@41 MARST26 $2.
@95 ML04V28 $2.
@103 ML08V28 $2.
@269 EARNG42 8.
@49 PVREG25 $2.
@543 HLEVEG18 $2.
@33 ECAGE26 3.
@23 ICSWT26 10.
@19 YEAR99 4.
@1 PUCPID26  7.
@8 PUCHID25  7.
@15 D31FAM26  2.
@17 D31CF26  2.;

run;
data Sonam.ec2007cf;
infile ec2007cf;
    input 
@34 AGYFM46 3.
@8 YEAR99 4.
@1 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec2008pr;
infile ec2008pr;
    input 
@36 ECSEX99 $1.
@41 MARST26 $2.
@95 ML04V28 $2.
@103 ML08V28 $2.
@269 EARNG42 8.
@49 PVREG25 $2.
@559 HLEVEG18 $2.
@33 ECAGE26 3.
@23 ICSWT26 10.
@19 YEAR99 4.
@1 PUCPID26  7.
@8 PUCHID25  7.
@15 D31FAM26  2.
@17 D31CF26  2.;

run;
data Sonam.ec2008cf;
infile ec2008cf;
    input 
	@34 AGYFM46 3.
	@8 YEAR99 4.
@1 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec2009pr;
infile ec2009pr;
    input 
@36 ECSEX99 $1.
@41 MARST26 $2.
@95 ML04V28 $2.
@103 ML08V28 $2.
@269 EARNG42 8.
@49 PVREG25 $2.
@559 HLEVEG18 $2.
@33 ECAGE26 3.
@23 ICSWT26 10.
@19 YEAR99 4.
@1 PUCPID26  7.
@8 PUCHID25  7.
@15 D31FAM26  2.
@17 D31CF26  2.;

run;
data Sonam.ec2009cf;
infile ec2009cf;
    input 
	@34 AGYFM46 3.
	@8 YEAR99 4.
@1 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.ec2010pr;
infile ec2010pr;
    input 
@36 ECSEX99 $1.
@41 MARST26 $2.
@95 ML04V28 $2.
@103 ML08V28 $2.
@269 EARNG42 8.
@49 PVREG25 $2.
@559 HLEVEG18 $2.
@33 ECAGE26 3.
@23 ICSWT26 10.
@19 YEAR99 4.
@1 PUCPID26  7.
@8 PUCHID25  7.
@15 D31FAM26  2.
@17 D31CF26  2.;

run;
data Sonam.ec2010cf;
infile ec2010cf;
    input 
	@34 AGYFM46 3.
	@8 YEAR99 4.
@1 PUCHID25  7.
@12 D31FAM26  2.
@14 D31CF26  2.;

run;
data Sonam.combinedpr;
set Sonam.ec1996pr Sonam.ec1997pr Sonam.ec1998pr Sonam.ec1999pr Sonam.ec2000pr Sonam.ec2001pr Sonam.ec2002pr Sonam.ec2003pr Sonam.ec2004pr Sonam.ec2005pr Sonam.ec2006pr Sonam.ec2007pr Sonam.ec2008pr Sonam.ec2009pr Sonam.ec2010pr;
run;

data Sonam.combinedcf;
set Sonam.ec1996cf Sonam.ec1997cf Sonam.ec1998cf Sonam.ec1999cf Sonam.ec2000cf Sonam.ec2001cf Sonam.ec2002cf Sonam.ec2003cf Sonam.ec2004cf Sonam.ec2005cf Sonam.ec2006cf Sonam.ec2007cf Sonam.ec2008cf Sonam.ec2009cf Sonam.ec2010cf;
run;

/* added for the captured listing */
proc means data=Sonam.combinedpr n min max;
  var ECAGE26 ICSWT26;
run;
proc means data=Sonam.combinedcf n min max;
  var YEAR99 AGYFM46;
run;
