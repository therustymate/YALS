# YALS
Yet Another Linux Shellcode for CTF Challenges

## Disclaimer
> [!WARNING]
> This project and all associated materials are provided **strictly for Capture the Flag (CTF) purposes only**.
>
> **Any use of this project and associated materials outside authorized CTF environments is strictly prohibited.** Unauthorized access to systems, networks, or devices using these materials may result in serious legal consequences.


## Usage
```bash
LHOST=<IP> LPORT=<PORT> make            # Build
LHOST=<IP> LPORT=<PORT> make rebuild    # Build After Cleanup
                        make clean      # Cleanup
                        make raw        # Dump
```


## References
* [https://syscalls.mebeim.net/?table=x86/64/x64/latest](https://syscalls.mebeim.net/?table=x86/64/x64/latest)
* [https://syscalls.mebeim.net/?table=x86/32/ia32/latest](https://syscalls.mebeim.net/?table=x86/32/ia32/latest)
* [https://medium.com/@danielorihuelarodriguez/write-your-own-shellcode-754b80630e58](https://medium.com/@danielorihuelarodriguez/write-your-own-shellcode-754b80630e58)
* [https://github.com/Fadouse/linux-shellcode-loaders](https://github.com/Fadouse/linux-shellcode-loaders)
* [https://github.com/rapid7/metasploit-framework/blob/master/modules/encoders/x86/shikata_ga_nai.rb](https://github.com/rapid7/metasploit-framework/blob/master/modules/encoders/x86/shikata_ga_nai.rb)
* [https://genxcyber.com/shellcode-xor-encoding-custom-decoders-bad-chars/#4_Building_an_XOR_Encoder_in_Python](https://genxcyber.com/shellcode-xor-encoding-custom-decoders-bad-chars/#4_Building_an_XOR_Encoder_in_Python)
* [https://genxcyber.com/bad-characters-null-bytes-restricted-character-sets-shellcode/](https://genxcyber.com/bad-characters-null-bytes-restricted-character-sets-shellcode/)