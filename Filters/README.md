# Low-pass and Band-pass filters

After having verified the functionality of the passive RC low-pass filter in LTSpice, I have created a band-pass filter with the two cutoff frequncies being 1kHz and 10kHz.

## Transfer functions of the filters

Here, I have implemented the band-pass filter as the series superposition of a high-pass filter of cutoff frequency ~1kHz and a low-pass filter of cutoff frequency of ~10kHz

### Low-pass filter
The given low-pass filter is an inactive RC filter, whose transfer function can be derived as:

In the Laplace domain, (Assuming LTI character)

$$\mathcal{L}\{V_{out}(t)\} = \mathcal{L}\{V_{in}(t)*h_{LP}(t)\}$$

$$V_{out}(s) = H_{LP}(s) V_{in}(s)$$

$$H_{LP}(s) = \frac{V_{out}(s)}{V_{in}(s)}$$

Due to resistor and capacitor being in series, we are able to define the proportionality of the $V_{i}(s)$ with the reactances of R, C as

$$V_{in} \propto R + \frac{1}{sC} \quad;\quad  V_{out} \propto \frac{1}{sC}$$

$$H_{LP}(s) = \frac{\frac{1}{sC}}{R + \frac{1}{sC}}$$
$$H_{LP}(s) = \frac{1}{1 + {sRC}}$$

### High-pass filter
The given high-pass filter is an inactive RC filter, whose transfer function can be derived similarly as to the above:

In the Laplace domain, (Assuming LTI character)

$$\mathcal{L}\{V_{out}(t)\} = \mathcal{L}\{V_{in}(t)*h_{HP}(t)\}$$

$$V_{out}(s) = H_{HP}(s) V_{in}(s)$$

$$H_{HP}(s) = \frac{V_{out}(s)}{V_{in}(s)}$$

Due to resistor and capacitor being in series, we are able to define the proportionality of the $V_{i}(s)$ with the reactances of R, C as

$$V_{in} \propto R + \frac{1}{sC} \quad;\quad  V_{out} \propto R$$

$$H_{HP}(s) = \frac{R}{R + \frac{1}{sC}}$$
$$H_{HP}(s) = \frac{sRC}{1 + {sRC}}$$

### Band-pass filter
This implementation of the band-pass filter uses only resistors and capacitors, whose transfer functions can be derived:

In the Laplace domain, 
$$H_{LP}(s) = \frac{V^{(1)}_{out}(s)}{V^{(1)}_{in}(s)} = \frac{1}{1 + {sR_{(1)}C_{(1)}}} \quad ; \quad H_{HP}(s) = \frac{V^{(2)}_{out}(s)}{V^{(2)}_{in}(s)} = \frac{sR_{(2)}C_{(2)}}{1 + {sR_{(2)}C_{(2)}}}$$

And, as we are able to observe, $V^{(1)}_{out}(s) = V^{(2)}_{in}(s)$

Which implies 

$$\frac{V^{(2)}_{out}(s)}{V^{(1)}_{in}(s)} = H_{BP}(s) = H_{LP}(s)H_{HP}(s)$$

$$H_{BP}(s) = \frac{sR_{(2)}C_{(2)}}{(1 + {sR_{(1)}C_{(1)}})(1 + {sR_{(2)}C_{(2)}})}$$

We are able to interpret these functions by 

(i) writing $s = j\omega$, due to capacitor reactance being exactly $-90\degree$ out of phase. (Essentially a conversion to fourier transform)

(ii) taking the magnitude of the complex number.

## Cutoff-frequencies of the filters
### Low-pass filter
We define the cutoff frequency to be the point where the transfer function takes up a value $~70.7\%\ (\frac{100}{\sqrt{2}} \% \ to\ be\ exact)$ of the maximum value it could take.

As $s \longrightarrow0;\qquad |H_{LP}|\longrightarrow 1$

$\quad s \longrightarrow \infin;\qquad |H_{LP}|\longrightarrow 0$

$$|H_{LP}| = \frac{1}{\sqrt{2}}\quad at \quad \omega_{c} = \frac{1}{R_{(1)}C_{(1)}} \quad ; \quad f_{c} = \frac{1}{2\pi R_{(1)}C_{(1)}}$$

### High-pass filter
Similarly,

As $s \longrightarrow0;\qquad |H_{HP}|\longrightarrow 0$

$\quad s \longrightarrow \infin;\qquad |H_{HP}|\longrightarrow 1$

$$|H_{HP}| = \frac{1}{\sqrt{2}}\quad at \quad \omega_{c} = \frac{1}{R_{(2)}C_{(2)}} \quad ; \quad f_{c} = \frac{1}{2\pi R_{(2)}C_{(2)}}$$

### Band-pass filter
The cutoff frequencies would be the same as that of the constituent high-pass and low-pass cutoff frequencies.

## Calculations for the question
We require

$$f_{c-HP} = 1kHz\ ;\ f_{c-LP} = 10kHz$$

Keeping a standard capacitor capacity of 50 nanofarads, 

$$C_{(2)} = C_{(1)} = 50nF$$
$$R_{(2)} = 3183.0989 \Omega\ ;\ R_{(1)} = 318.30989 \Omega$$

This can be confirmed through the waveforms attached.