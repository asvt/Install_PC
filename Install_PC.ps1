param(
    [string]$bitlocker = "True", [string]$polices = "True", [string]$ext_readapt = "False",
    [string]$ext_natural = "False", [string]$raccourci_mediation = "True",
    [string]$compte_admin = "False", [string]$balabolka = "False",
    [string]$langue_fr = "True", [string]$alim_optim = "True", [string]$update_notice = "True",
    [string]$no_veille = "False"
)
function ToBool([string]$v) { return ($v -match "^(?i)(true|1|yes)$") }
$Options = @{
    bitlocker           = ToBool $bitlocker
    polices             = ToBool $polices
    ext_readapt         = ToBool $ext_readapt
    ext_natural         = ToBool $ext_natural
    raccourci_mediation = ToBool $raccourci_mediation
    compte_admin        = ToBool $compte_admin
    balabolka           = ToBool $balabolka
    langue_fr           = ToBool $langue_fr
    alim_optim          = ToBool $alim_optim
    update_notice       = ToBool $update_notice
    no_veille           = ToBool $no_veille
}

$LogoBase64 = "iVBORw0KGgoAAAANSUhEUgAAAQAAAAEACAIAAADTED8xAAAACXBIWXMAAC4jAAAuIwF4pT92AAArN0lEQVR42u1dd3wU1fbPnz55+uwNEMQklEBIIIUuT+z1Z++V3gSUZ0NBxfJU1GdNCCEEFRBFQLBhRZD0CumBZDe992Sn7++WmdmZ2Q2QumXO93OMm80mu8yc773fc+655/rZAQATw8/dHwAAcCeAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAABTAwgAMDWAAAMKyS5JEv5/D0B+T3L3JzcLgAC9hyvfFokJrkzEr6curvFv9clT/a7oYIjyxd0XwBcABDg9ODzP2VPFQf8sojO1JCdqAU4HQAAXcBrUVVeTunm9XRI6JbZe6johtmUIzQeF+u+F6m18ZTRvfZ8rXc+fWMMV/4crWsEVLuUKFnH587n8J4nN4woWcgVLuMLlXPEz3PEXuJJ1vOVtvvxjoSpOqP1GaPxZbPlbbD8qdVkkrlESuk7m4Hpa6mQVEKMbAAFkOHu83dXQLgk2yVaOvbx+H1+5iSt9jStYyuY8yGbdxKbPYFLDmeSJTNJYJjHQyUYzSWPwj7CN0xt5MnEMfo2L3wpiUkKZ1Ag2fRabfQub8xB6R67kVb4iWqjbLbQki12lEt/aDTWNlKD/UHdfbA+CeQmgH+ZdixlJZJG7C81HhKot2Nfz5yJHZ9KmMMkTiL8GYB/Fbh3EJAdjN02ZzKaGsanhLPJXFxZ+Uovo/rfCmJRJ+O+jd0HvlUSpEkDoMZ5B75h5LXvsHjSN4NkDzRutyZKtAn14V/9qEE46mIsArrSNqH+BIHZZhcYDfNmHXOEyNutmNPSS4dkfOxx6gFw/JZR4OXLNSL1nhzksZTKj/baXNtnpGS1VIuW3RtygxMCsoJ9zHIN+mn0Ll7+QK31TqP1WbM+W2AbJxeVwpZfMBN8ngJPT81jeqD9FxreLbVl89Rdc8bPs0TsUjw8k7h6M3Es/PIf3n3/3yegHUOYcddoxsGKsrKOSJ7LpV7G5D3Ila/nqL4XWdIlrkowXSqAXx1TBg+8SQHsLyWCvSz4KXdjpkbApWslmXk8kDXWU8cTj9e6u8zNPNydKUEPPh5BZgoQWyRPYjNls7mO85S0Ur4udxw16SZ0efZ4JPkgAo8hRn7fbRVuFULePK34Oaxs0QGIZPQaPjrKkwR7PeJW7n+5cYQxOKB/GyYEE+mn2bWgC5Gu2C+25aHTQX08lQPJFjeQrBNAtEomqyMEKRxTE9hy+IgoNeGzqFMcQiH1C8Qafc/qeTBHhOMJOHo8vS4I/Hg6ybkQTo1C1VWw/JgmM/jILRo3k5fB6AmjmaP14L7JiaxpvfY89eice7XBoGMRgeRNJLNy7hM3AkUEJZsKVKxNGMrljMB9QuJ99K3f8eaF2t9h1QtItYDtpJO+EtxLAWd9L8vOi0JaJ/T77/4jICcSyHt/gSGXqd3/86rGmXBw1ng4j13A0NvTksXs567tC8yGJb9HfCy+eFryPAHqpI8p+j/R9RwFf/hl79C4S0QYofh8Bg32vyaDMDEQoIm7gGBrngtmMOVzhCr5mB46eJe2tUUIF9TZ5PLyGAE6pTPIk8nu2TqjdxeY9gUcvKu5VaQt+3/9kwBMpCaCpRgpjcx7gyz5EalMSbJqbhTOqdm8QSF5AAOUKUrWD163IACOKrSnc8TVs+lUkZz+OBLWR4PcDzQRFQEYQJijTAhp3ULRQ8prQdFDi29RpWQkVPFcdeTQBFL+X5ItIrylby1d9zh67D1cB4EEoBMZ7d08LJLiiaylYIF3DFT8rNPyEqwMdt9KxFKPcSY+AJxLAMVRQ16d+j9ROWxZX8gqTNgNn69CQL49D4PfuZ4ImdA6Xcw+JgWhy5gpXCnXfiWytZk5QImZ7t3OCpNlooX5rCgJoXF90uL7ICI0H2Px5THIIWbUJ1aZ03H77wVwxgYYKoSRUGMOkz+KKVgn1+yWuQR381UKsk/i3JAgSzyO1O3AKylMIoBf6iutzTUL1FzihmYgLiclVjgS/93zTyNEImQm02Dt9NlFHP0t8s3rfnTng0t0xGZD1NxncTwD9qC/Krm8r463vMxlXMwkBSOvL1xFc39tMc78i5PQRXlUYgxOpx18UO/JpWs/oEiJ+hq+rb3jmpfYd33InLJLBYfRM6AsZ3EkATUZfUEd9sbOAK1nPpE2Tl+VpYgfNrSnuv51g/UEGwoTkUNvhy7j8hcgNRKetdoQU6GmhauZNJX7nlI2YUH3tHU1r3+w88DtfU6d7JdVIQu8TTe4hgCa+cYz6YkcuGhXkdL4s9MPA9X3M1DgBl6VkXC1xzfjWi6LBcUWeR19b3v2odMhQ69BxlnNGlp55meVfI8pHh9fe/VjLe5/aElPE9g4jGQwa6TTIMNgEcCl4xPZsruhpNCoQ158MAa4JDI1r4UzSOKH5EJUABicReZwztSWkINe3Xja2bOi4suHj0VfrRQGWs4eX/uNS63mjKkJn1T25rG3zl2xBkb5OSZLJcBrTwuARwGWGR2w/yhWvxtVX4PqmswhbQgBv3WDHM4CTCiJTgtjZVREyy3L+qLLLxlovHYOZgGzYuLJhQfiZ80dZzrys9IxLrJeMRmKpcfXLHXt/4Msq9H9HlPiTBQyDQgBXeX2s9Y8/TzKbY8jlgPSOuQwpW1tSEJvzoFxSKhpCYTIJ2O3181cg8WMlHq8aIkOZOi0gQ8+cd4VlyFDLWcPLrgytvvm+pvXvdv3+l1DfoPuLrpKqA0wAl67fZeFK1uKUDhr1wfXNa5PxPoTUCNFWZiehsL5fmB07qyS1b/sGEQAP+dTpnUwmwzBKhiDrxYEoVMABwzkjK8ZNqb1/butnsUzmUZHRb3lTAoYBJIDG9wVHFYP1XQbvSgkAwQOGVVBioFD3HRkneUMmSBTwDMCVliHPRm7t0vtdMAGTIUgOGC70R3NC6ZmXosihMmJOw5LV7Tt2ccUntG80IASgEbjs+jTSFdqFyhgm/Sqc3NRkeNx9A8DcaUxKBBoKueMv4hlA5A31QapQqb7hbjSoW5HgORUHXM0MQYpGQgHDUCSTEDGq5tze+Nwrnd8fQAFDPxPARX5Tsgt1e9nsW0jNYAi4PpjGwm1JE9ism3H/JacVMZILwsnQptc3lP7j0jJ9GNBjJgwlofOwIBQxO5Kq/pP6kwDOcl9oTWJzH1HK9MH1wQw2GS8LJAeL7Tl2V7kgTABJsh1OsJyDZoCx3YUBvSEDmhaGjUPKqn8I4NiQ6Ih0S7niZ0jfgTG0nRMsaYG5sghbgj9ftYXs8OCMaoJkbMT29ooJ0y0XXFnWQxV0OgFDXwngQvMInXz5Z7iWIXE0LZGFGh6w7oxJCbcljuEKliiV0k41ESQUrntiWek/h1mJmu9f6z0BXFbtC42/sNm32nCkOwk0D9hpcSB5IpM+W+QaiQoyFsaJJBnaFr8dJ0M9hwAqUzULW4VcwVJStzweXB/stA3XRNiSxgrNf8nJUH1Rg5wMLTpuHTrOeunovocBfSWATvOIPOmt2cZb38OLGlju00ZL4Ppgp28RTEIAZ33XTpOhBn+jC7eCUH3tHSQU7rcwoDcEcKF5mn5Hmodk9ydTuc+C94P1xMgMEMTmPKC22TK4nJwMXfdWX5Kh/ToDyHtWyrmiZ0hvzWA2zaF5oO0UWA+NJENTw0Wbxe6qNJrWdXb9edhy9uW4Hq5fVZCfC/9WIep3JavPcs1C5WYmbSZpGBYmpzjdfx3BvNdoTcRuGgYYZwBCCaG1rTxoKk6GDsQMoHN7AQUeDhaKymOVE0LDT8jdbQlXqi1JWAh5wfpgeG9A4mju+At2l6XRmBSYFXWPLi4dYqwM7SsBZKcXsd+Lou6N6yvaBF500EBUaICTUy18VTybdavclEptDgM0AOuV2ZCQzroJnwJIhnyDMBE5DidDN39ZesYlOBnafyrID3m29p262pj85Iq9n6ZumLtv5cwtbz707eHd+bZOVjsbOMIAoUuo28fmPEzPeGOhwBOsl4arBFAwKbRn2Z1WxNTlMLag2HrJaGu/xwC44K6kCTn6pud+W3PLjsVhMfOCoxdNjnlqWtzisE3zJ0a/fNtXP8VlNtfJWzCRQCITglLkLNnF5r/xIgDe0zga0yBN3ckOTAA7TSM1EZWbSE2EMRkqyslQsWr2LZZzr+jHZKjftjcOv/P4dytmbEGOviBk49LI2BUzt6yaFY+Gf/Qk+rpyVvySiNj5wdHPXvflrg8Sq0ublc9EoxNH00Kx/Rh34mVc7p8QAA0dwHpkJAwYwxYsUDqKOiVDySTQ+OJ6eX9MfxEA+T0a5p+aHrfqqnhk1O/Rt+ir+gA9iX60bOpmNDMgbsSvO1hyrFbzychsoBxOIdqseF0sYw7pazJeXRqD2QDsFBxIDmHTZ0lsI/Erp2ZBJBnaeeB3eW9APwkhPzTAr9A7vUuTmTArfvm0zfMmRKGJ4tMVP+ccKXNMUpgGmkYPXDNf/TmbfRs5yxaiZLBTGl4KQJOA0PSn5LJPBImMhcbm8nFTLBf499sMcBKn744GaDZAXxeEbkRTx4Z5+5J/LOYYXg0PyGzAK1GyTajfz+Y+Sk+xZbEWAhqAdWMpuE8EZ3nbLtdEuOiWhR7UPjS/dMgw67D+CQN6RgDDbICk0aJJMUhErb9v159f5XS02NTZQA4P1MbOLUe4wuUkSg5QtkSCLgLTGZNKaiKO3aceKWAMhWll6Mb4fqyJ6A0B9OFBPGLC4vBNSBetuWX7/ui0hqr2bqPkjlz+xFombSrZHjkRwgMwIwdSJjEpYWJXiXNNhBoHs7n51osDcTK0P8KA3hNAywQaJaPAYO6EqNVXf77j7SPlRQ1qAkvRRUp4YCvnyz9kM67VbJUEXQSGbDKL98cECrXfSK6SofIaFMdXzbpJ7hjnCQQgFqeGB8tJsgh9G/vCb8WZ1booWdf6HEXJX7LZtyutzyFKBgsjcfBorvhZu6tkqF3pGdr47Lr+UkH9RQCNLiKzwVMoSg6JXhK+6aOlP2YdtKhFFqIxSmaEhh/ZvMdolAzNgsxuKaQmIvMGUhNh3CBGioJIMvSHX0rPGo7j4D6roH4mgCFKRl8Xhm5EUfJbj+z5e2+BrZPT50y1UXISV7SC7KoJ1EfJ7r4lYINqpCYiabzYlmF32iBmV/ZMCg2N5YFhlosCPG4GcJ0sQlFy2Kb5IdGv3PX1ga1ZrQ1dxmSRo0N6HjkFbJoSJUOyyIQWSWoiNpLdYK7CAJoMvfcJyz+H9b0mYgAJoNLgqRlxckkFSRY9f8O23R8l15a1OJJFgp4Gtgq+/GMm4xpyLLN8PAwLusgcRtrFjeHy55H+/k5hgCRXhrZ+EiuHAX1TQQNOAAcNaLJoVvyyKThKRnz4/LW/LLl12qU+bZSMK66rt7NH7yRryfSAMOiwYgqzJYcwaTNEtsH57Az8DEmGMtk51gv9+14ZOkgEMOiiVbikIg7FBsumxEY980teYoVKA4HXhwcii4+IzHuCnAqsNlKH8MCHDd9ZW+Jooel3u9MGMU0ylKucep3l3JF9VEGDTQADDVbMiFsQsnFR2Kb3F+xP++UEzwvGKFmSo2QBR8kryXmDAXCAkq9bBIPCAMtbtCaiu2Row6o1WAX1rVmQewigo8FVOEpeNClmYejG9fd/e/Dr3M42RlNZJJJUgBol5/MlrzFp0w1RMgs08CGTz844dq9EvN+5aS49OqBj7w+lQ4b2MQxwJwF0yaKZ2BaHbULhwUu37vg+Jq2xpl2dDWiLSEoD/AxTyVd8xmZer42SITzwISNnZ6RMFjuL7S6b5tJzVKtry0aFns7RAR5NAAMN8MaDyFgUHjx73RffvJdQeaJJ5r0jWaQsonEtAoqSj92lOUYbkkU+YxG0JsIudZsMReq45o6HLWcP70sY4CkE0DGBJoum4o0H6PHmNb8XZ1Q5omRDSYXICY2/cnlPMsnBTJLuuDEID7zX5D4RRc+4bJprJ92y0JMt/4tSkqG+QgBicWqUjB6g2WBJROwnT/2Ufciqb9aij5Jbk/FZq/iYYX+lXwvQwIuN1ERcJwmd9DB14yRAk6HpWdYLaDK0l2GAZxJAHyUrJRULJ8W8/djepB+KmC65pELgndaSOwv50jeY9BmaKBnCA280pSaiNY1WQus4oPawsjGVU661nHtF2VCfmgFchQd0/81kvP/mlbu//m3b0fYmR0kF9n/NydsSU8VXRDOZ15EoOQiiZO80cpBweVR3NREiR5KhK57H52YP72VlqBcQwEADFCUjRTQvOPr5G7ft/SSlvqLVUVIh6qNkvlWo2ckeu4dJHAsV115n5OyMsWzek65rInAWBNdEdOzeT44O6GUy1GsIoGMCqSxaGhmLouSnZ2/94rW/ygrqHQOD3L1LbVsk4Cg5fx6OkuWKa4iSvcDIjB3KpE0T2Rq7qw1iNAzgq6rLRk60Xjzax2cAHQe0Gw+mxS2YiPffxDz3W2FapSZGolEy79iQ2ZrCFa8mUXIAiZLD8BakVJgNPNQYcnYGGrOExl+c+0TIlCAbTWpufaAX56h6MQEMuogmi3BJxeSYDxZ+j0sqWEGNkuXZQKVBVzFveQufWEy2n7r9NoOd1MjZGSXrXdZEyEcHSFLLho973S3LuwlgCA/QnLBwUgxiwlsP7zn0bZ7a0lR2fmX1AF/NziK8Nz851N03GKxbI4etkD4RR++kQ5hz01zaLcuWnGY5f1Tvjg7wBQIYaCDvvwmOXvt/uKVpU0272vldGUgEsS2DSZpA4gGQQJ5rDD07I2USrYlwbppLG5qLXV2V4VdbzhvVi23yvkMAlQZPTd9CNx4snbL5oVEf7otKRYO/wNNrRxJqKDKo3GhL8KdJITCPNXLqSoQt0Z+v2Sk5HSSsDYUblq7unQryNQJoaID33yyfFkfbmNIu8PIZH3a7fKBlSrjb7zFYt94vZ6sjmaRxXNEq1zURSres9p17EAGsPa8M9U0CYMO1pTFvPPgtHfuVc0BEcsla2Yw5NrxO7P7bDObs9/TcLTw/o8dJQbYjI9msm0lNhLwh2KCC0APOWl42YgKuDAUCUEORwLwJUXs+Spb3FcgQyGlTqUzyBJICggDAU0zj92SVBm8ADMDHrec+yld9LnWV0moIF6cn0cpQnq++/i7L2ZeX9TAZ6psEoDvxl4RvOp5VQ5fGlMwxCQAqom0JARAAeILp/T5CXqxEk/Oxe/iKz8SOfNXfJWe/V1yf1kS0fhxTesalZT2sifBNAiBD+ue1e77hWIf+cQQA+QtwcQQEAG70e4fEJ/1hsd+Tw+aybuEt7whtGZqFfLIEJomq16uxrzoboMe2I8l1jy2xnHcFzAAO/bPrg0Sqf+yafjIS18ikX2VLDnG7E5jQNMfpRuDoFu/wHo2zEZnX8ifWCc2HJKFLHe+p30sGoIiOdxTGcUUnWj74DJ+bdN4oon96vBTggwSgCwKLJscUpVeppUGEAzhdgK6yMvxDADD4rk9D20lM0hgs8dNnckVPCw0/S3ybXekRSIvb7Qa/J1JHVUFCU3P7zt219zxhHTqu9B+XWs4ZiQf+YUG96JLigwRYQdT/ujt3cgwvb52T0wX4zAW+7AMIANzh95G4xD9pHPb71ClcwWKh7luRqXFIfDw8CTq/V6WOkvmROL7rryONq9aUj59m+ecwfHA88vjLx9P0f+96BPkgAVbO2jIvOPqrt4+o+R9t2MTmPmxDtwECgEEb7x0pnVA29xG+aqtos0gOnSPS8d5xj1S/FxzVb2x+UcuGT6pm3Ww5ZwTO91/gj52eHBLTx95YvkYAVf/kJZXTDcRq5aCdNF1kiPQE/TMglkJD23C5XU3yBLIvbwJJ6USJnYWSQ+eIhtBWohsfBVEr8YX6xvZtX9fc+aj1srGlZ1xiOZdIneHjaaTbLwcG+xoBkCH9s/aOnbZOjuofNXrCl7f+O1tiIOifgRnvw+RUZkoI6WYZxGbfxlneEVvT1O5uakrHGNpSia9IHZFhu347WL9kdfnYSMuQobjvA/L1fvV7nyUA1j8Tora/eVirf8gMgOdT7viLpP06EKDfXJ88CFf8PhAZmzGHO7FWaP5bElmp+9BWJgTpfeaQOjl5zW+8VzntehTXYqlzUQDO6/dB4puLAE9NxxUQC0M35hwp0+ofZRW4i826yYYPZXK/63ivMSnaFH4kHv6TxuIjQNNnccWrhcYDEteiCW2NOke5F4I2q8NXVbfFb6+5/SHrJaNL/3EJ2eQ+ji5pDZDf+yYBcP4nIvalW3fYOli73G6aTrACrgNty8QLLlAB0R/jPSv7fQCTGsEVLOLrvhXZWm0K35jSoRIfSx3HApZos3Ue+KN+wcpy/0lovMeJ/AGTOqYgwMqZW+YHR3+x/pC6F0xfAREDCdA+DPnGKh0u73Gh+nPRZpWUOgXakcCFxHfK6jCZR5te+W9l5DWWc0bgcy4uDsR+r0idfjn9znQEoLuEkf45SvpnIQJo9A+6JXYuf64NKiB6Mt5rUpnalM69OKWjrdJRqgxdSR1R6/dceWVbTHz1zfdZLwrEvUzOG0UXsAZtvPdlAiBbGhH74s3bu9pZSad/SAKUqcInL6XAHsjTcn3ygDRTSp5IeiuNY7Nv5a3vIhkpp+pdVekYpI6jZL+jo/P7A3VPLisbFYIXbv91OW7kNrhSx/cJsHJWPNI/W9cdNOR/aIttoW6fDQVq+KZCAODS6Q2hbajccjjzOr7kVZzSOWWVjprNVIZ89EomNaPppdcrJ822nDXcMmSoQeq40e99jQB4G+QsfDBrxu8lBv0jku7y3PHnMQEgAdrteE9TmbQ6LYBJn4GrdBoPSHxrd1U6doPra6WOtbz109jqa++wXuhPFm6vJAu3bpD4ZiHAihlxy6bEPn/jto5Wxq42UZKFkF0SOtBIxsAWML3f0x23bBoNbcfhLD6u0lkq1O0V2Tp9KpOkdJw1Plm4VSdboaW1Y/f3dY8uKhsRTKTOCOxkROp4yHjvuwSYuWV+SHTcmj/smhZiZNDC+R+hJZFJHMekQgWoU5VOsrLxKu9xUqVj1egcUe6n5CzxDTVqosgkpTY+u7Zi4kxco/bPYdZLRnuIxDcFAWgbCKR/Ug8c1+oftakqb93AJPibXP/oN6DQlE4wTumUfyp2FBhSmZJG4ut2YOEFLI3UOVHa8mF01ZzbkcjBfn+hP/Z77PpjrR7v+r5DAKJ/Nj933ZdtpF+0qn8UecqzR++yJQW5MQHq1I43XLEIV6b+VPMrjnqbHo73Or+fSDZeBZGUzgay8UqbLJY7x7jwe31WR2hsat+5p/b+J5Gvy+X4yJk8UuKbggB4/WtidMxzv9nlgzNk/SMnQDvymeQQPMsPov7RK41I9axvvBckJYQcZjMey+6ksWRrCLGkMeRbZEF4hMaL1uRjy4tQEZo/pdCje1boUplylc4YJmMOf2Kt0HJEEhnN/lrXoS2dQLULt0jx2w4nNjy9pjxoaumQoQ6p40lZHdMRgOofRICkH4u09T/y2VK4B1bsIC0AO9IpkcrxlSHYm3FehWz8Qz6Nns+YzWbdxB67h8t9lMt7ksufzxUs5goW4Qd5c7m8x9mc+9mj/8dm3cCmX4WiUtzD1PFHAjFDkHBPCSFvF6G8V4R+xiDPO6p0ruKKnxUafxf5Fn1KR3Ctc5RaHYfUKShu2fAxLsc/9wqc1bnQX5vVcbsTm5oASP8snbJ59ZzPW+o7if7R3k78DXKpAd0Box/sJxN5HSgr7Mxr2LwnuJJ1fFW80Pir2JYudllwrZjQ5dzrWDMkS7iOUuiQuCbJVia254gtR4T6/XxlDF/yGle4nD12H/rLeF85rcZJ9CfsGk+W+cIVv/fHZCtYItTtlpSUjqRN6Sjjver6dqdsptDQ2L59V+3dj1mHjsVSR65RI1kd73d9HyEAHf6jV/+iy/+oC8BdpbjF9gDoH/1mv3AySBOnz7qZO/4CX7sLOa7Et0n2buGQ2/RsGyXutJ8GJL5d7CpBYoav+Yq3vosmEPbo7WzqVCyrSJUOX71NZCo0oa0o6VOZThLfUY4vsVzXH4calj1bPiZCJ3VINtM3/N5XCDBdbgCRsL9Qn/+RC+CE6m39rn+0Q74cViaHsLkP8eWfiG3ZkmAzuLAiNgStl2uzinb9A8PiqpKOFNQSy27mDU5iqtBcIXYWaicTu9wavnupo915mJPf/Ob7VdOut/xrBK7V8SGp45sEeGpG3PKpm5/+99bm2g7DDKD0AF1k678eoMT1J8sZFbxyNJrNvJ6z/Fdsy5I3eCiLD3SLt2ZQP92h/SS6SO+7KjHk99K/WDSmMp2ljnbnYW1d2+df1dz5CHIILPHPH4Wd3ksS+aYmwAqc/t/46cqfXesfphofAtAfBXCOdVPs+mNxcVjuI0LdHiRFtJue7M6bngYa2sylgxi6D2DIZkqGcvyFq8oDJmOJT3ceItf3IYnvywR4ijbACo4+vDuf6B9N+SEtgKvdpewA7lMAoFTDR5DE5Tguf57Q9Kc+rNQJm8Hw+76ByTrW9Oo7lRFzLGdfjlQ+2Xno3dlMUxJgetwypH9mb22oarO71j9L+6h/HB26ce++MWzuw0LTQX0xsDwAu9ulTwaZlzzP5hW2fBhdfcNdaIC3nDVclvjI9c3n975AAFz+ELrxo2U/2vXZT1n/sHV4A0BvD0FSyoMjcBo+4Uo28zoseLQtPexe4PoOAqCLYrO1b99VfeM9ZSOC8T6sIUMt/7ocj/10S4oJ5L5vEWC6rH8Ofp3rrH+wLqnbwyTgHau90D/qMirWPMkhvPU9mtCUR317PwS1boTY2mY7dKT5rQ9qbnug7MpQNBWQHP9I0nqE5HyGel9Fg+kIgPM/0zavmhVfX44L1kXBqH/YwuVkA0DP9I9+4Pdn8x4X249qYlz5Ldztwz2DIw8lioYDJviqms4ffml84bWqf99mHRZkoVn/86/EzqFEBb49M3grAej23/8t/kFSul+p3m+X8z/TSQlQrxR/0lj0i3xlDN5NJu8pU09Y8jLv15BAkwuiXUk0ZECP2YLitvgddU8ur5g023rBlXhaoHECXf310RDZKwlA93/NmxD1+/ZjrvVP7ddMYgB7+hsAHAP/ZCScULArVwgrjPJi1z8VHQxrYfgatncwyekoXK6990ncm40siuGA4eJA31sf8EoCrCDrX+hBrbXFruR/HIlwnP9ZePr5H2V5KxJXaCYH8+WfqQO/l2qeXjKBrhLoySA0NHb9cahp/bvVN91bdsVEvN9lyFDczYFqpOFeHz17JQFo/uf9Bfu1+kdmAl7fKSMdcCf1LMefGMhm3Sy2JjlaFsulBD7r/Sdjg7NGQsNKWUXHN3sbVjxfOf0G5PE4YFA1Eu1R7oVk8D4CIP2DYt+546N++TwbZ7c5Qb19dP+XUP0Fqf+JPIX+UWVPciiKd7njz0t8i6L4fXzgPyV0K8uUDNoTqlmWOZrbFrO17rElFRNnWM4diVs30x1h3pZU9UICzMBnAC+ftrmqpMmuy//IQojNfeSU9c/aM2jRK1HM4Ej1KC7gbif0FBijZ2PA0G5LTG1575Paux8rDwzDSdUzL7OcMxIXkNJCOs8urPA+AqyYidv/v/vkdxrNr/quJHYU4grNkzYAVWRPOJ4ojt0rdhYoskdTMQZwgjFg0OyLp+Dr6jt/+q1pzfrqObeX0aSqNmAgKwyeNjN4GwGQ/rkqfl5w1I+bM2j+R3FWZf97+Se2hCtpF8uTpflxGfNorvR1vDfFHPFu/8LIBE4fMKB5uOh4+5dfNyxZXTnlGutFATiPhDTSBR6XVPUyAuADgKfjFFBFUaNd2fWruRkse/QOl/vfGa3sSRzDpE0V6n8gA7/dJxOdg4lTJFUZhsk82hoVV/fIoorxU+Wk6tnGpKq7+OBlBKD65+3H92ozn3Z6/gVy5JYUvDPLpf4hsgf9yJbgz+Y+JtpKycAvQLzbjzh1UrWl1fYXqcK49YGyUSG4XyIKGM69Qj4Axh0rDF5GALL/K/qHTel2TQN0OvLgPF3JazZ5/csY7zK0ojNpPF/2gXwIM8ieAYYxqSroA4byyo69PzT+Z23V7FuQ38sdtS5QkqqDtcLgTQSg+mdpZKw1rw45raicgC0vhPFtTMYcJQI2ZHvC8cCfeZ3YfFi3vuvNNW1eBKNGwisMmqSqILB5hW1bd9TPX1ERMsty3hWDmVT1JgKsIMc/vvnwbtr8WbP+Rcof6r/HjUOU8k9MAznexV1xuOL/SFyDV9e0+QbUG+c6qdrRYUtKa/lfVO29T5SPjpADhnNGyEnVAZgWvIkASP/MnRC1LyrVjvWP4LiccvnDYlviGFr+6ahnpvFu7S67Js0PA79H4FRJVVyF8dvBpnVvVV9/F97DcJZchSEHDP00M3gNAcgBwHFLI2JLc2rxFRPkEgg5/O2yMLSGWW4GSOuZA7i8eWLXCSXeNV91g5fARVJV0FdhlFg6vvkOV2FMuRbNBpYzhzo0Ut+Sql5DAGSLwza9/sC3VP+IonzOppz+r4hW2p+EywN/SphQFe/tpfwmhD5gEA0aSWJZNjunNWZr3aOLK4Kn4051tGz7ogB8cHzPk6peQwBc/xwcvefjFDvRP/qMG7oot9uSJrCpU3BhTyIa+OeKnUUQ73o1XCw8O5Vt2xJSWt77pOaOh8sDwy1nX06SqiN7lFT1DgIQ/bNlSUTs8awaydEAVKL6R2g+jEt6kPcnBjJp04WabdTZIdHpOzBMC5qDmCj46lq8te25V6r+fWuZdmvb0LEkqdotGbyDAFj/hG967d5veE479tvl9H/xc7a/hzNJQVzRKtFW7sMbWQB2l0lVbaWqKHKFxe1f7KxfuKoy/Gq8te2MS3D0fAHZ5+kUOnsHAcj+96hd7yfayQF4dnn1l+5+rMRnuWXdJDT+qqnohIHfFFAHQtdVGDaGychu/Wxz3UPzy4OmWs4ZSQ9usl7sSKp6AQFo/mdxWExRWqVW/9Du3nxVPF/6hlzTptnIAt5vLpwyqdrc0nXw76ZX38aNYUYG44VnUrbtBQTA2c/I2Ffv+Ya18ZJjC5jCfK5JuQKC0qoHXN/U0DBBUpKqupmBs5R17N7fuPplFDB4LgFo4Lty5pZVs7c+GvDJjv/+bddsf9H/gx1FQe6++ADPgnMqybAK5IkEeIp4P3J9JP0Xh22aPzH61bu/KS9qlJSub87/NBj4ASdHd0lVzyKAPOrPil9FXH9ByMY3H9p95LsCjhXsmhbh7r6YAK+H6kueQgBV8OCOV5Ni0Kj/1iO7k34odpz5LoL3A/of7icALXJeOQt7/8JJGxeGbnznie/Sfj2hqh1Z90vg/YD+hzsJoAqelaTPIRr4N8zbl/lHqfrhREEC2QMYULiHAKrr0xafiybH/G/x99mHLPQz0WS/PsYFAAYEg00Ah+vPwKc7Itf/cOmPuQnl9NMgoa/t8+zuiwPwffitu3Pn4Lv+gpCNi8JiPl35c35yBf0caom/HdZxAYMIvw8Wfj84rr/qKtn1l0XGRq/+tTCtin4CddQHvwcMPvy2vPznIIz66AESPEsjY2Oe++1EVg19b+z6Igh9gDvht+fj5AEc9anrB0cvnxYX99IfpTm19F3JSSVU7YDWB7gTfn9+lTOgrr9iZlz8uj/LCxvo+ymjPgh9gEfAL/OP0n53fTTeI9dHyueL9YfKSQ9DO6njFwUQPADPgh+SJX12/TjV9ZdN3TxvQhSKd7e/ebjqhFyojGJcRfCA6wM8C37NtR39EuZi1w+OfvrfW3duSKgjJzfaFdeHUR/gsfBD/3287Kdeuv5MnNxcNgW5ftR/rvli90fJ9RUO15dg1Ad4PDABftqc2btRf2lk7NwJUc9e98XeT1Iaq9vpXwTXB3gRMAGKM6p7GuZi1x8f9fyN2/ZHp7bUd9C/BUu5AK+DH/3fhrn7Tu73suAhro/C3DW37PgpLrOtqYv+Org+wEshE+Crd46cxPtXEtdfEhE7Pzj6pdu+OrA1S3V93KRflIv1wfUBXgeZAEe+K3ClduSNuUvC8cbctXfs/O3Lo51tDP0V/fkU4PoAr4RMgLKCeucMj7wnPTj6lbu+Pvh1rq2DpS8GwQPwGfipjz5e9pPTnvTo1+/fdXh3HtPF0dfoXd/dnx0A6DMcBPhxcwYWPOQUOiR4Xn/w2yN7CziGpz+FUR/gk3AQoDizmrr+W4/sSf6xmOfkZlqwRQvgw/DTfrPvs9S0X46rB5iB6wN8HjoCqO6u7EkHwQPwcfgZvqfFa3YY9QHmgJ/zUzDqA8wDv77/CQDAewEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqQEEAJgaQACAqfH/tNfuGKui20UAAAAASUVORK5CYII="
# ============================================================
# INSTALL PC - Version 2.0.5 (corrections : anti-gel UI, exit propre)
# ============================================================

$IsAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $IsAdmin) {
    if ($PSCommandPath) {
        $a = "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
        foreach ($k in $Options.Keys) { $a += " -$k`:$($Options[$k])" }
        Start-Process powershell.exe -ArgumentList $a -Verb RunAs
    } else {
        Start-Process ([System.Diagnostics.Process]::GetCurrentProcess().MainModule.FileName) -Verb RunAs
    }
    exit
}

Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName System.Windows.Forms

# --- Anti-double-lancement ---
$mutex = New-Object System.Threading.Mutex($false, "Global\InstallPC_Mutex")
if (-not $mutex.WaitOne(0)) {
    [System.Windows.Forms.MessageBox]::Show("Une installation est deja en cours. Attends sa fin.", "Install_PC") | Out-Null
    exit
}

# --- Log ---
$Source = Split-Path -Parent ([System.Diagnostics.Process]::GetCurrentProcess().MainModule.FileName)
$LogFile = Join-Path $Source "install_PC_log.txt"
function Log-File { param([string]$msg)
    try { [System.IO.File]::AppendAllText($LogFile, ("[{0}] {1}" -f (Get-Date -Format "HH:mm:ss"), $msg) + [Environment]::NewLine) } catch {}
}

# --- Compte cible ---
$targetUser = $null
$active = (Get-CimInstance Win32_ComputerSystem -ErrorAction SilentlyContinue).UserName
if ($active) { $n = ($active -split '\\')[-1]; if ($n -like "ordi*") { $targetUser = $n } }
if (-not $targetUser) {
    $c = Get-ChildItem "C:\Users" -Directory -Filter "ordi*" -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($c) { $targetUser = $c.Name }
}

# --- URLs ---
$UrlPolices   = "https://raw.githubusercontent.com/asvt/Install_PC/main/Polices.zip"
$UrlBalabolka = "https://www.cross-plus-a.com/balabolka_portable.zip"
$UrlNVSA      = "https://api.github.com/repos/gexgd0419/NaturalVoiceSAPIAdapter/releases/latest"

$PublicDesktop = [Environment]::GetFolderPath("CommonDesktopDirectory")
$UserDesktop   = [Environment]::GetFolderPath("Desktop")
$Desktop = $PublicDesktop
$tf = Join-Path $PublicDesktop (".wt_" + (Get-Random))
try { "t" | Out-File $tf -Force -ErrorAction Stop; Remove-Item $tf -Force } catch { $Desktop = $UserDesktop }

function Test-Internet {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    foreach ($probe in @("https://github.com","https://www.google.com","https://www.microsoft.com")) {
        try { $null = Invoke-WebRequest -Uri $probe -UseBasicParsing -TimeoutSec 8 -ErrorAction Stop; return $true } catch {}
    }
    return $false
}

# ============================================================
# ETAPES LOURDES (telechargements)
# ============================================================
function Install-NVSA {
    $nvsaDst = "C:\Tools\NVSA"; $verFile = Join-Path $nvsaDst "version.txt"
    $release = Invoke-RestMethod -Uri $UrlNVSA -Headers @{ "User-Agent" = "InstallPC" } -UseBasicParsing
    $asset = $release.assets | Where-Object { $_.name -like "*x86_x64.zip" } | Select-Object -First 1
    if (-not $asset) { throw "Asset NVSA introuvable" }
    $installedVer = if (Test-Path $verFile) { (Get-Content $verFile -Raw).Trim() } else { $null }
    if ($installedVer -eq $asset.name -and (Test-Path (Join-Path $nvsaDst "Installer.exe"))) {
        $inst = Get-ChildItem $nvsaDst -Filter "Installer.exe" -Recurse | Select-Object -First 1
        Unblock-File $inst.FullName -EA SilentlyContinue
        Start-Process $inst.FullName -ArgumentList "/S" -WorkingDirectory $inst.DirectoryName -Wait
        return "NVSA a jour"
    }
    $zip = Join-Path $env:TEMP $asset.name
    Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $zip -UseBasicParsing -TimeoutSec 120
    Unblock-File $zip -EA SilentlyContinue
    if (Test-Path $nvsaDst) { Remove-Item $nvsaDst -Recurse -Force -EA SilentlyContinue }
    New-Item -ItemType Directory -Path $nvsaDst -Force | Out-Null
    Expand-Archive $zip -DestinationPath $nvsaDst -Force
    $inst = Get-ChildItem $nvsaDst -Filter "Installer.exe" -Recurse | Select-Object -First 1
    if (-not $inst) { throw "Installer.exe NVSA introuvable" }
    Unblock-File $inst.FullName -EA SilentlyContinue
    Start-Process $inst.FullName -ArgumentList "/S" -WorkingDirectory $inst.DirectoryName -Wait
    $asset.name | Out-File $verFile -Encoding ASCII -Force
    return "NVSA installe"
}

function Install-Balabolka {
    $dst = "C:\Tools\balabolka_portable"
    $exe = Get-ChildItem $dst -Filter "balabolka.exe" -Recurse -EA SilentlyContinue | Select-Object -First 1
    if (-not $exe) {
        $zip = Join-Path $env:TEMP "balabolka.zip"
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $UrlBalabolka -OutFile $zip -UseBasicParsing -TimeoutSec 90
        Unblock-File $zip -EA SilentlyContinue
        if (Test-Path $dst) { Remove-Item $dst -Recurse -Force -EA SilentlyContinue }
        New-Item -ItemType Directory -Path $dst -Force | Out-Null
        Expand-Archive $zip -DestinationPath $dst -Force
        Remove-Item $zip -Force -EA SilentlyContinue
        $exe = Get-ChildItem $dst -Filter "balabolka.exe" -Recurse -EA SilentlyContinue | Select-Object -First 1
    }
    if (-not $exe) { throw "balabolka.exe introuvable" }
    Unblock-File $exe.FullName -EA SilentlyContinue
    $sh = New-Object -ComObject WScript.Shell
    $ln = $sh.CreateShortcut((Join-Path $Desktop "Balabolka.lnk"))
    $ln.TargetPath = $exe.FullName; $ln.WorkingDirectory = $exe.DirectoryName
    $ln.Description = "Balabolka - lecture a voix haute"; $ln.Save()
    [Runtime.InteropServices.Marshal]::ReleaseComObject($sh) | Out-Null
    return "Balabolka installe"
}

function Install-Polices {
    $regName = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts"
    $marker  = "C:\Tools\polices_installees.flag"
    if (Test-Path $marker) { return "SKIP (deja installees)" }
    $fonts = (Get-ItemProperty -Path $regName -EA SilentlyContinue).PSObject.Properties.Name
    if ($fonts | Where-Object { $_ -match "OpenDyslexic|Luciole|Andika|Accessible DfA" }) {
        (Get-Date) | Out-File $marker -Encoding ASCII -Force
        return "SKIP (deja presentes)"
    }
    $zip = Join-Path $env:TEMP "polices.zip"; $ext = Join-Path $env:TEMP "polices_ext"
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::Tls12
    $hdr = @{ "User-Agent" = "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" }
    try {
        Invoke-WebRequest -Uri $UrlPolices -OutFile $zip -Headers $hdr -UseBasicParsing -MaximumRedirection 10 -TimeoutSec 90 -EA Stop
    } catch {
        throw "Telechargement polices echoue : $($_.Exception.Message)"
    }
    Unblock-File $zip -EA SilentlyContinue
    $b = [System.IO.File]::ReadAllBytes($zip)
    Log-File "Polices : taille recue = $($b.Length) octets"
    if ($b.Length -lt 4 -or $b[0] -ne 0x50 -or $b[1] -ne 0x4B) {
        throw "Polices.zip invalide ($($b.Length) octets, 1ers octets=$($b[0]),$($b[1]))"
    }
    if (Test-Path $ext) { Remove-Item $ext -Recurse -Force -EA SilentlyContinue }
    New-Item -ItemType Directory -Path $ext -Force | Out-Null
    Expand-Archive $zip -DestinationPath $ext -Force
    $fontDir = [Environment]::GetFolderPath("Fonts")
    $files = Get-ChildItem $ext -Recurse -File | Where-Object { $_.Extension -in ".ttf",".otf",".ttc" }
    $nb = 0
    foreach ($f in $files) {
        Copy-Item $f.FullName -Destination $fontDir -Force
        $val = $f.BaseName + " (TrueType)"
        if ($f.Extension -eq ".otf") { $val = $f.BaseName + " (OpenType)" }
        New-ItemProperty -Path $regName -Name $val -Value (Join-Path $fontDir $f.Name) -PropertyType String -Force | Out-Null
        $nb++
    }
    if (-not (Test-Path (Split-Path $marker))) { New-Item -ItemType Directory -Path (Split-Path $marker) -Force | Out-Null }
    (Get-Date) | Out-File $marker -Encoding ASCII -Force
    Remove-Item $zip -Force -EA SilentlyContinue
    Remove-Item $ext -Recurse -Force -EA SilentlyContinue
    return "$nb polices"
}

# ============================================================
# ETAPES LEGERES
# ============================================================
function Invoke-CleBitlocker {
    if (($env:COMPUTERNAME -notlike "PNL*") -and ($env:USERNAME -notlike "ordi*")) {
        [void][System.Windows.MessageBox]::Show("Outil reserve aux PC lyceens de Normandie.","Acces refuse","OK","Warning"); return $false
    }
    $SelfPath = [System.Diagnostics.Process]::GetCurrentProcess().MainModule.FileName
    if ($SelfPath.Substring(0,1) -ne "C") {
        [void][System.Windows.MessageBox]::Show("Lance l'outil depuis le disque C:.","Info","OK","Warning"); return $false
    }
    try {
        $cn = $env:COMPUTERNAME; $un = $env:USERNAME; $d = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
        $fp = Join-Path $Desktop ("Cle-BitLocker_${cn}_${un}_${d}.txt")
        $BLV = Get-BitLockerVolume -MountPoint "C:"
        $Recovery = ($BLV.KeyProtector | Where-Object { $_.KeyProtectorType -eq "RecoveryPassword" }).RecoveryPassword
        @(
            "==== INFORMATIONS DE CET ORDINATEUR ===="
            "Nom du PC   : $cn"
            "Utilisateur : $un"
            "Date        : $(Get-Date)"
            ""
            "==== CLE BITLOCKER DU DISQUE DUR (C:) ===="
            $Recovery
            ""
            "==== COMPTES DE CONNEXION ===="
            "Compte Region : $un@educ.normandie.fr (existe tant que tu es lyceen)"
            "Compte personnel : .\Admin"
        ) | Out-File -FilePath $fp -Encoding UTF8 -Force
        if ($Options.compte_admin) {
            $jour = (Get-Date).DayOfWeek
            $pp = switch ($jour) {
                "Monday"    { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("bGF2YW5kZQ==")) }
                "Tuesday"   { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("bWF1dmU=")) }
                "Wednesday" { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("bWVudGhl")) }
                "Thursday"  { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("amF1bmU=")) }
                "Friday"    { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("dmVydA==")) }
                "Saturday"  { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("c2FmcmFu")) }
                "Sunday"    { [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("ZGVuaW0=")) }
            }
            $sec = ConvertTo-SecureString $pp -AsPlainText -Force
            if (-not (Get-LocalUser -Name "Admin" -EA SilentlyContinue)) {
                New-LocalUser -Name "Admin" -Password $sec | Out-Null
                net user Admin /logonpasswordchg:yes | Out-Null
            }
            $ag = (Get-LocalGroup | Where-Object { $_.SID -eq "S-1-5-32-544" }).Name
            Add-LocalGroupMember -Group $ag -Member "Admin" -EA SilentlyContinue | Out-Null
        }
        $msg = @("La cle BitLocker de ce PC est :","$Recovery","Elle est enregistree dans un fichier sur le bureau.","Garde ABSOLUMENT une copie ailleurs !","Par exemple, prends une photo de cet ecran !") -join [Environment]::NewLine
        [void][System.Windows.MessageBox]::Show($msg,"Confirmation","OK","Information")
        return $true
    } catch {
        [void][System.Windows.MessageBox]::Show($_.Exception.Message,"Erreur","OK","Error"); return $false
    }
}

function Set-LangueFR {
    try {
        $cur = Get-WinUserLanguageList
        if (($cur[0].LanguageTag -notmatch "^fr") -or ($cur[0].InputMethodTips -notcontains "040C:0000040C")) {
            $l = New-WinUserLanguageList "fr-FR"
            $l[0].InputMethodTips.Clear(); $l[0].InputMethodTips.Add("040C:0000040C")
            Set-WinUserLanguageList $l -Force
            return "Langue/clavier remis en francais"
        }
        return "Deja en francais"
    } catch { return "ECHEC" }
}

function Set-Alimentation {
    try {
        powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 3    | Out-Null
        powercfg /setdcvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 3    | Out-Null
        powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS PBUTTONACTION 3 | Out-Null
        powercfg /setdcvalueindex SCHEME_CURRENT SUB_BUTTONS PBUTTONACTION 3 | Out-Null
        powercfg /setactive SCHEME_CURRENT | Out-Null
        return "Capot/bouton = arreter"
    } catch { return "ECHEC" }
}

function Set-NoVeille {
    try {
        powercfg /change standby-timeout-ac 0   | Out-Null
        powercfg /change hibernate-timeout-ac 0 | Out-Null
        powercfg /change disk-timeout-ac 0      | Out-Null
        return "Veille sur secteur = jamais"
    } catch { return "ECHEC" }
}

function Set-UpdateNotice {
    try {
        $p = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU"
        if (-not (Test-Path $p)) { New-Item -Path $p -Force | Out-Null }
        Set-ItemProperty -Path $p -Name "NoAutoRebootWithLoggedOnUsers" -Value 1 -Type DWord
        return "Prevention avant redemarrage mise a jour"
    } catch { return "ECHEC" }
}

function Set-Extensions {
    param([bool]$readapt, [bool]$natural)
    try {
        $map = @{}
        if ($readapt) { $map["emgfmfgandmhbgleikkoaebngboghfpe"] = @{ installation_mode="normal_installed"; update_url="https://clients2.google.com/service/update2/crx" } }
        if ($natural) { $map["kohfgcgbkjodfcfkcackpagifgbcmimk"] = @{ installation_mode="normal_installed"; update_url="https://clients2.google.com/service/update2/crx" } }
        if ($map.Count -eq 0) { return "Aucune extension" }
        $json = $map | ConvertTo-Json -Compress -Depth 5
        foreach ($pol in @("HKLM:\SOFTWARE\Policies\Microsoft\Edge","HKLM:\SOFTWARE\Policies\Google\Chrome")) {
            if (-not (Test-Path $pol)) { New-Item -Path $pol -Force | Out-Null }
            Set-ItemProperty -Path $pol -Name "ExtensionSettings" -Value $json -Type String
        }
        return "Extensions poussees"
    } catch { return "ECHEC" }
}

function New-RaccourciBureau {
    param([string]$url, [string]$nom, [string]$dest)
    try {
        $ico = Join-Path $env:ProgramData ("$nom.ico")
        $iconPath = $null
        try {
            $pngBytes = [Convert]::FromBase64String($LogoBase64)
            $fs = [System.IO.File]::Create($ico)
            $bw = New-Object System.IO.BinaryWriter($fs)
            $bw.Write([UInt16]0)
            $bw.Write([UInt16]1)
            $bw.Write([UInt16]1)
            $bw.Write([Byte]0)
            $bw.Write([Byte]0)
            $bw.Write([Byte]0)
            $bw.Write([Byte]0)
            $bw.Write([UInt16]1)
            $bw.Write([UInt16]32)
            $bw.Write([UInt32]$pngBytes.Length)
            $bw.Write([UInt32]22)
            $bw.Write($pngBytes)
            $bw.Flush(); $bw.Close(); $fs.Close()
            if (Test-Path $ico) { $iconPath = $ico }
        } catch { $iconPath = $null }

        $sh = New-Object -ComObject WScript.Shell
        $ln = $sh.CreateShortcut($dest)
        $ln.TargetPath = $url
        $ln.WorkingDirectory = "C:\Windows"
        $ln.Description = $nom
        $ln.IconLocation = if ($iconPath) { "$iconPath,0" } else { "shell32.dll,13" }
        $ln.Save()
        [Runtime.InteropServices.Marshal]::ReleaseComObject($sh) | Out-Null
        return if ($iconPath) { "Raccourci + logo OK" } else { "Raccourci (icone par defaut)" }
    } catch { return "ECHEC raccourci" }
}

# ============================================================
# INTERFACE
# ============================================================
[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Installation des logiciels" Height="520" Width="520"
        WindowStartupLocation="CenterScreen" ResizeMode="NoResize"
        Background="#FFFFFF" FontFamily="Segoe UI">
    <Grid>
        <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/><RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/><RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>
        <Border Grid.Row="0" Padding="24,16,24,16">
            <Border.Background>
                <LinearGradientBrush StartPoint="0,0" EndPoint="1,0">
                    <GradientStop Color="#003C7D" Offset="0"/><GradientStop Color="#0066B3" Offset="1"/>
                </LinearGradientBrush>
            </Border.Background>
            <StackPanel>
                <TextBlock Text="Installation des logiciels" FontSize="20" FontWeight="Bold" Foreground="White"/>
                <TextBlock Text="Tout se fait automatiquement. Connexion internet requise." FontSize="12" Foreground="#D6E4F0" Margin="0,3,0,0"/>
            </StackPanel>
        </Border>
        <Border x:Name="BannerWarn" Grid.Row="1" Background="#FFF3E0" Padding="16,10,16,10" Visibility="Collapsed">
            <TextBlock Text="Pas de connexion internet. Certaines installations ne pourront pas se faire." FontSize="12" Foreground="#B26A00" TextWrapping="Wrap"/>
        </Border>
        <ScrollViewer Grid.Row="2" VerticalScrollBarVisibility="Auto" Padding="24,10,24,6">
            <StackPanel x:Name="PanelStatus"/>
        </ScrollViewer>
        <StackPanel Grid.Row="3" Margin="24,6,24,18">
            <ProgressBar x:Name="Progress" Height="10" Minimum="0" Maximum="100" Value="0" Foreground="#00A651" Background="#E6E6E6" BorderThickness="0"/>
            <TextBlock x:Name="StatusText" Text="Preparation..." FontSize="12" Foreground="#444444" Margin="0,6,0,0"/>
            <Button x:Name="BtnDone" Content="Terminer" Height="44" FontSize="15" FontWeight="Bold" Foreground="White" BorderThickness="0" Cursor="Hand" Margin="0,10,0,0" Visibility="Collapsed">
                <Button.Template><ControlTemplate TargetType="Button"><Border Background="#003C7D" CornerRadius="10"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/></Border></ControlTemplate></Button.Template>
            </Button>
        </StackPanel>
    </Grid>
</Window>
"@
$reader = New-Object System.Xml.XmlNodeReader $xaml
$Window = [Windows.Markup.XamlReader]::Load($reader)
$PanelStatus = $Window.FindName("PanelStatus"); $Progress = $Window.FindName("Progress")
$StatusText = $Window.FindName("StatusText"); $BtnDone = $Window.FindName("BtnDone")
$BannerWarn = $Window.FindName("BannerWarn")

function UI-Add  { param([string]$t) $Window.Dispatcher.Invoke([Action]{
    $tb = New-Object System.Windows.Controls.TextBlock; $tb.Text="  En cours : $t"; $tb.FontSize=13
    $tb.Margin=New-Object System.Windows.Thickness(0,3,0,3); $tb.Tag=$t
    $PanelStatus.Children.Add($tb)|Out-Null; $StatusText.Text="En cours : $t" }) }
function UI-Done { param([string]$t) $Window.Dispatcher.Invoke([Action]{
    foreach($c in $PanelStatus.Children){ if($c.Tag -eq $t){$c.Text="  OK  $t";$c.Foreground=[System.Windows.Media.Brushes]::Green} } }) }
function UI-Fail { param([string]$t) $Window.Dispatcher.Invoke([Action]{
    foreach($c in $PanelStatus.Children){ if($c.Tag -eq $t){$c.Text="  !!  $t";$c.Foreground=[System.Windows.Media.Brushes]::Orange} } }) }
function UI-Skip { param([string]$t) $Window.Dispatcher.Invoke([Action]{
    foreach($c in $PanelStatus.Children){ if($c.Tag -eq $t){$c.Text="  --  $t";$c.Foreground=[System.Windows.Media.Brushes]::Gray} } }) }
function UI-Prog { param([double]$p) $Window.Dispatcher.Invoke([Action]{ $Progress.Value=[math]::Min(100,$p) }) }
function UI-Refresh { $Window.Dispatcher.Invoke([Action]{}, [System.Windows.Threading.DispatcherPriority]::Render) }

# ============================================================
# EXECUTION
# ============================================================
$Window.Add_ContentRendered({
    $online = Test-Internet
    if (-not $online) { $BannerWarn.Visibility = "Visible" }
    Log-File "=== Debut. En ligne=$online. Cible=$targetUser. PC=$env:COMPUTERNAME ==="

    # --- Cle BitLocker ---
    if ($Options.bitlocker) {
        UI-Add "Cle BitLocker"; Log-File "DEBUT BitLocker"
        try { if (Invoke-CleBitlocker) { UI-Done "Cle BitLocker"; Log-File "OK BitLocker" } else { UI-Fail "Cle BitLocker"; Log-File "ECHEC BitLocker" } }
        catch { UI-Fail "Cle BitLocker"; Log-File "ECHEC BitLocker $($_.Exception.Message)" }
    }
    UI-Prog 20

    # --- Raccourcis + reglages ---
    UI-Add "Raccourcis + reglages"; Log-File "DEBUT reglages"
    try {
        if ($Options.raccourci_mediation) {
            $lnk = Join-Path $Desktop "Mediation numerique.lnk"
            $r = New-RaccourciBureau -url "https://mediation-numerique.normandie.fr" -nom "Mediation numerique" -dest $lnk
            Log-File "Raccourci Bureau: $r"
        }
        $ext = Set-Extensions -readapt $Options.ext_readapt -natural $Options.ext_natural; Log-File "Extensions: $ext"
        if ($Options.langue_fr)    { $r = Set-LangueFR;     Log-File "Langue: $r" }
        if ($Options.alim_optim)   { $r = Set-Alimentation; Log-File "Alim: $r" }
        if ($Options.no_veille)    { $r = Set-NoVeille;     Log-File "NoVeille: $r" }
        if ($Options.update_notice){ $r = Set-UpdateNotice; Log-File "Update: $r" }
        UI-Done "Raccourcis + reglages"; Log-File "OK reglages"
    } catch { UI-Fail "Raccourcis + reglages"; Log-File "ECHEC reglages $($_.Exception.Message)" }
    UI-Prog 40

    # --- Etapes lourdes (anti-gel via DispatcherTimer) ---
    $jobs = @()
    if ($Options.polices)   { $jobs += @{ name="Polices";   fn={ Install-Polices } } }
    if ($Options.balabolka) { $jobs += @{ name="Balabolka"; fn={ Install-Balabolka } } }
    if ($Options.balabolka) { $jobs += @{ name="Voix NVSA"; fn={ Install-NVSA } } }

    foreach ($j in $jobs) {
        if (-not $online) { UI-Fail "$($j.name) (hors-ligne)"; Log-File "ECHEC $($j.name) hors-ligne"; continue }
        UI-Add $j.name; Log-File "DEBUT $($j.name)"; UI-Refresh

        # Timer qui garde l'UI vivante pendant le telechargement
        $timer = New-Object System.Windows.Threading.DispatcherTimer
        $timer.Interval = [TimeSpan]::FromMilliseconds(100)
        $timer.Add_Tick({ UI-Refresh })
        $timer.Start()

        try {
            $res = & $j.fn
            $timer.Stop()
            UI-Done $j.name; Log-File "OK $($j.name) : $res"
        } catch {
            $timer.Stop()
            UI-Fail $j.name; Log-File "ECHEC $($j.name) : $($_.Exception.Message)"
        }
    }
    UI-Prog 85

    # --- Raccourci Mes fichiers ---
    if ($Options.compte_admin -and $targetUser) {
        UI-Add "Raccourci Mes fichiers"; Log-File "DEBUT raccourci"
        try {
            $uf = "C:\Users\$targetUser"
            if ($uf -notmatch "\\Admin$") {
                if (-not (Test-Path $uf)) { New-Item -ItemType Directory -Path $uf -Force | Out-Null }
                $sh = New-Object -ComObject WScript.Shell
                $ln = $sh.CreateShortcut((Join-Path $Desktop "Mes fichiers - $targetUser.lnk"))
                $ln.TargetPath="C:\Windows\explorer.exe"; $ln.Arguments="`"$uf`""; $ln.WorkingDirectory="C:\Windows"
                $ln.IconLocation="shell32.dll,4"; $ln.Save()
                [Runtime.InteropServices.Marshal]::ReleaseComObject($sh)|Out-Null
            }
            UI-Done "Raccourci Mes fichiers"; Log-File "OK raccourci"
        } catch { UI-Fail "Raccourci Mes fichiers"; Log-File "ECHEC raccourci $($_.Exception.Message)" }
    }
    UI-Prog 100
    $StatusText.Text = "Termine ! Tu peux fermer."; $StatusText.Foreground=[System.Windows.Media.Brushes]::Green
    $StatusText.FontWeight=[System.Windows.FontWeights]::Bold; $BtnDone.Visibility="Visible"
    Log-File "=== Fin ==="
})

$BtnDone.Add_Click({ $Window.Close() })
$null = $Window.ShowDialog()
exit 0
