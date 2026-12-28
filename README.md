# YALS
Yet Another Linux Shellcode for CTF Challenges

## Disclaimer
> [!WARNING]
> This project and all associated materials are provided **strictly for Capture the Flag (CTF) purposes only**.
>
> **Any use of this project and associated materials outside authorized CTF environments is strictly prohibited.** Unauthorized access to systems, networks, or devices using these materials may result in serious legal consequences.


## Dependencies

### Build Tools
* `nasm-0:3.02-2.fc45.x86_64`
* `gcc-0:16.2.1-3.fc45.x86_64`
* `gcc-c++-0:16.2.1-3.fc45.x86_64`
* `make-1:4.4.1-13.fc45.x86_64`
* `binutils-0:2.47-1.fc45.x86_64`
* `xxd-2:9.2.1514-1.fc45.x86_64`
* `coreutils-0:9.11-6.fc45.x86_64`
* `sed-0:4.10-2.fc45.x86_64`

### Libraries
* x86
    * `glibc-0:2.44-3.fc45.i686`
    * `glibc-devel-0:2.44-3.fc45.i686`
    * `libgcc-0:16.2.1-3.fc45.i686`
    * `libstdc++-0:16.2.1-3.fc45.i686`
    * `libstdc++-devel-0:16.2.1-3.fc45.i686`
* x64
    * `glibc-0:2.44-3.fc45.x86_64`
    * `glibc-devel-0:2.44-3.fc45.x86_64`
    * `libgcc-0:16.2.1-3.fc45.x86_64`
    * `libstdc++-0:16.2.1-3.fc45.x86_64`
    * `libstdc++-devel-0:16.2.1-3.fc45.x86_64`


## Development Environment
| Component         | Specification                     |
|:------------------|:----------------------------------|
| Operating System  | Fedora release 45 (Forty Five)    |
| Architecture      | x86_64 (AMD)                      |
| Kernel            | 7.3.11-300.fc45.x86_64            |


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