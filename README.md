# ascii-on-PTY

1- Mova a pasta scripts para o seu **home**  

2- Na pasta scripts, execute: 
```bash
sudo chmod +x scripts/std_ascii.sh
```

3- Adicione ao seu **.bashrc**: 
```bash
# ASCII banner on first terminal emulator
source "$HOME/scripts/std_ascii.sh"
```

4- Por fim, execute: 
```source .bashrc``` 

5- Novas artes ascii podem ser adicionadas a pasta **"ascii_arts"** (dentro da pasta scripts). As artes são sorteadas.
