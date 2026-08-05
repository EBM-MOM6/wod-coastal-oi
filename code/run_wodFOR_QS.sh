#!/bin/bash
# Converting the native WOD ASCII file to formatted data file.
# VERSION, Qiang Sin, 2025.12.10
# === USER SETTINGS =======================================================
# List of measurement platforms
platforms=("APB" "CTD" "DRB" "GLD" "MBT" "MRB" "OSD" "PFL" "SUR" "UOR" "XBT")

# Path to your executable
exe="/glade/derecho/scratch/qiangsun/NOAA_MAPP/WOD/programs/wodFOR_QS.exe"
# ========================================================================
for platform in "${platforms[@]}"; do

    echo "=============================="
    echo "Processing platform: ${platform}"
    echo "=============================="

    # Base directories
    inpath="/glade/derecho/scratch/qiangsun/NOAA_MAPP/WOD/YEARLY/ASCII/${platform}/OBS"
    outpath="/glade/derecho/scratch/qiangsun/NOAA_MAPP/WOD/YEARLY/${platform}"

    # Ensure output path exists
    mkdir -p "${outpath}"
    
    for year in {1900..2024}; do
        base="${platform}O${year}"
        infile="${inpath}/${base}"          # full path to input file
        outfile="${outpath}/${base}"     # whatever output name you like
    
        # ---- Check if INPUT file exists ----
        if [ ! -f "${infile}" ]; then
            echo "Skipping ${year}: INPUT file not found -> ${infile}"
            continue
        fi
    
        # If output already exists, skip processing
        if [ -f "${outfile}" ]; then
            echo "Skipping ${year}: output already exists -> ${outfile}"
            continue
        fi
    
        echo "Processing navie ${infile} -> ${outfile}"
    
        # Write info into f_input in the format your Fortran code expects.
        # Here: line 1 = input file (with path), line 2 = output file name.
        cat > f_input <<EOF
${infile}
0
${outfile}
EOF
    
        # Run the executable (no interactive input)
        "${exe}"
    done
done
