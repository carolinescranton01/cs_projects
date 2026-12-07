# Tutorial on uploading reads to NCBI SRA using the ftp transfer method

When publishing sequence data it all must be publicly available, typically on the NCBI Sequence Read Archive. This tutorial details how to upload reads to the NCBI SRA from the HPC using the FTP method. This tutorial starts at the data upload step, so all metadata and sequence information must be entered into the SRA at this point. Also, all sequences should be gzipped in a folder on the HPC.

## Step 1. Open the HPC interactive desktop for ~24 hours (depending on number of files)

## Step 2. Create a new HPC environment for lftp

```
module load anaconda
source .bashrc
conda create -n NCBI_SRA -c bioconda

# once env is created, activate it
conda activate NCBI_SRA

# install the lftp package
conda install lftp
```

## Step 3. Navigate to folder containing all gzipped sequence reads using cd

## Step 4. Activate lftp connection to NCBI
You will need to use specific information associated with your bioproject to do this. The command should look something like this, where you replace username and password with the provided info on your bioproject under the FTP instructions

```
lftp -u [username],[password] ftp-private.ncbi.nlm.nih.gov
```

## Step 5. Navigate to your upload folder and create a new transfer folder
again, your upload folder is specified under the FTP instructions, but command should look like the following:

```
cd uploads/[your specific folder, specified in instructions]
```

Once in this folder, create a new folder for data transfer. Name the folder with the date, or some other specifying info. This is particularly important if you are transferring in multiple batches so you know what is being moved each time]

```
mkdir transfer_[name]
cd transfer_[name]
```

## Step 6. move all files into the transfer folder
The FTP connection allows you to move files from the directory which you connected in (see step 3, it should contain all of your files) and the SRA. The mput command with *.gz copies every file with the .gz extension (all of your gzipped data)

```
mput *.gz
```

Depending on how many files you have this could take a long time, so be patient! It shows the progress for each file as it runs.

## Step 7. Upload to SRA on the SRA portal
Back on the SRA portal, click the blue 'Select preload folder' button (above the instructions for Aspera/FTP/General file upload). About 10 minutes after creating the upload folder (step 5) it should appear in the window that pops up. Select that folder and click 'use selected folder'.

Be sure to click the "autofinish submission" button to ensure your submission continues if you leave the tab. You will receive an email when it is done or if any errors occur. 
