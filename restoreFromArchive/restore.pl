#!/usr/bin/perl
$rclone = "/varidata/research/software/rclone/latest/rclone";
$ENV{"RCLONE_CONFIG_MYREMOTE_TYPE"}="s3";
$ENV{"RCLONE_CONFIG_MYREMOTE_PROVIDER"}="AWS";
$ENV{"RCLONE_CONFIG_MYREMOTE_REGION"}="us-east-2";

print "go to https://vanandelinstitute.awsapps.com/start/#/\n";
print "choose the account and then select -access keys-\n";
print "you will need key, secret key and session token\n\n";
print "you can set ENV \n\tRCLONE_CONFIG_MYREMOTE_ACCESS_KEY_ID\n\tRCLONE_CONFIG_MYREMOTE_SECRET_ACCESS_KEY\n\tRCLONE_CONFIG_MYREMOTE_SESSION_TOKEN\nif the above are not set, you will prompted\n\n";
print "the path to restore should be something like smith-lab-archive/somefolder/torestore\nyou can supply multiple paths to restore\n\n";
die "please supply a path to restore\n" unless $ARGV[0];

unless($ENV{"RCLONE_CONFIG_MYREMOTE_ACCESS_KEY_ID"})
{
	print "enter your key: ";
	$ENV{"RCLONE_CONFIG_MYREMOTE_ACCESS_KEY_ID"}=<STDIN>;
	print "enter your secret key: ";
	$ENV{"RCLONE_CONFIG_MYREMOTE_SECRET_ACCESS_KEY"}=<STDIN>;
	print "enter your session token: ";
	$ENV{"RCLONE_CONFIG_MYREMOTE_SESSION_TOKEN"}=<STDIN>;
}


my $i=1;
my $s=$#ARGV+1;
for my $path (@ARGV)
{
	print "$i/$s restoring $path\t(this may around 1 sec per file)\n";
	system("$rclone -v backend restore  MYREMOTE:$path -o priority=Bulk -o lifetime=7");
	$i++;
}
