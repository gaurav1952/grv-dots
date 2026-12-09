### Home-manager packages 
```bash
home-manger packages | wc -1
```

### System-wide packages

```bash
nix-store -q --reference /run/current-system/sw | wc -1
```

### Everything in user profile

```bash
nix-store -q --reference /run/current-system/sw | wc -1
```
