# Finding Flanking Sequences

This directory contains scripts and data for extracting flanking sequences from a reference genome of *Coffea canephora*.

## Files

- **Encontrar_flancos.sh**: A shell script used to find and extract flanking sequences from the reference genome.
- **flancos_extraidos.fasta**: A FASTA file containing the extracted flanking sequences.

## Usage

1. Ensure that the reference genome and any required dependencies are available.
2. Run the `Encontrar_flancos.sh` script to extract the flanking sequences.

```bash
bash Encontrar_flancos.sh
```

3. The output will be saved in the `flancos_extraidos.fasta` file.

## Notes

- Make sure the script has execution permissions. You can set it using:

```bash
chmod +x Encontrar_flancos.sh
```

- The script is tailored for the *Coffea canephora* genome. Adjustments may be needed for other genomes.

## Author

This project was developed by Lucas.

## License

This project is licensed under the MIT License. See the LICENSE file for details.