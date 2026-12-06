NEWTON PROJECT SEARCH: SIMPLE START
===================================

YOU ONLY NEED TO DO THIS ONCE
-----------------------------
1. Download the ZIP file from ChatGPT.
2. In Windows, right-click the ZIP file and choose "Extract All...".
3. Open the new folder called "newton_project_stylistics".
4. Double-click "START_HERE.bat".

That's it. The first time, the file checks whether Python is installed and
installs the small helper programs the search needs. It then starts with the
first 250 records in the Newton Project's Mint collection.

A black window will open and show its progress. Leave it open until it says
"Done". If Windows asks whether to allow the installation, approve it.

WHERE THE RESULTS GO
--------------------
When it finishes, look inside the same folder for:

  newton_project_results\documents.csv
      A list of the documents it found.

  newton_project_results\occurrences.csv
      The matching words and monetary expressions, with nearby text.

  newton_project_results\xml\
      The original downloaded XML files. These preserve details that the
      spreadsheet may not show, so keep this folder.

HOW WE WILL RUN IT NEXT TIME
----------------------------
You do not need to understand the commands. When we want another batch,
ChatGPT will give you one exact command to copy and paste.

To run a command:
1. Open the "newton_project_stylistics" folder.
2. Click the address bar at the top of the folder window.
3. Type cmd and press Enter. A black command window opens in the right folder.
4. Paste the command ChatGPT gives you and press Enter.

For example, this command searches the NEXT 250 Mint records and saves them
in a separate folder so it does not overwrite the first batch:

  START_HERE.bat --collection mint --start 250 --limit 250 --out mint_batch_0250

OTHER COLLECTIONS (WHEN WE ARE READY)
-------------------------------------
Newton's other works:
  START_HERE.bat --collection works --limit 250 --out works_batch_0000

Newton's correspondence:
  START_HERE.bat --collection correspondence --limit 250 --out correspondence_batch_0000

A COMPLETE MINT COLLECTION DOWNLOAD (NOT NEEDED YET)
----------------------------------------------------
  START_HERE.bat --collection mint --limit 0 --out all_mint_results

IMPORTANT
---------
- The computer needs an internet connection while downloading documents.
- The first run may take several minutes.
- Keep the results folders. They contain the source XML and the search output.
- The search finds possible examples. It does not decide what they mean.
- Catalogue author names do not prove who physically wrote a document.
- Send the CSV files or the complete results ZIP back to ChatGPT for analysis.

If anything goes wrong, do not try to fix it yourself. Copy the messages from
the black window and send them to ChatGPT.
