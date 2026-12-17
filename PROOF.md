# A low-regularity obstruction to open dense mixing for Axiom A flows

## The result

Dolgopyat's Conjecture 1 [1] asks whether, for every $r>1$, the
exponentially mixing Axiom A flows contain a relatively open dense
set in the $C^r$ topology. We give a negative answer, using a saddle
basic set and a nonintegral value of $r$.

**Theorem.** There is a closed smooth three-manifold and a nonempty open set of
$C^{3/2}=C^{1,1/2}$ vector fields, all Axiom A, in which fields with a
nonmixing nontrivial basic component are dense. The topology here uses
the full Hölder norm of the first derivative in smooth charts. The component
is one of the pieces of the spectral decomposition of the nonwandering set.
Even for the zero potential it has no decay of correlations of the kind in
the question.

In particular one cannot require an exponential correlation bound
on every nontrivial basic set for every Hölder potential and every
Hölder exponent on a relatively open dense set of fields. We use
only the implication from the bound for Lipschitz observables to mixing.
The result leaves the restriction to $r\ge2$ undecided. At that
regularity, Field, Melbourne and Török [3] proved open dense rapid
mixing. Their lower-regularity theorem for attracting components does
not apply to this saddle.

**Strategy.** On a small symbolic cylinder, rounding the return times
directly can require a perturbation with large derivative Hölder
seminorm. We first gain a little
regularity of the return data by a perturbation of the **vector field**.
Then we move each two-ended interaction to the middle of its word by
a coboundary. The resulting mixed differences decay fast enough for the smooth
extensions to be summable in the full Hölder norm. In particular we never use
density of smooth vector fields in this norm.

Write

$$
 a=1/2,\qquad b=65/128,\qquad
 \lambda=B^{1024},\quad \theta=B^{-1023},\quad \Lambda=B^{1025},
$$

where $B$ is a sufficiently large integer. We use Euclidean coordinates
and, in the dynamical estimates, the maximum norm. All implicit constants
are finite, independent of word length and dyadic scale. They may depend
on the field and on a fixed size of an auxiliary perturbation.

## 1. A section with an isolated horseshoe

We give details to ensure that perturbing a roof on a smaller invariant
subset of a larger transitive component is unnecessary.

### 1.1. A smooth model on the sphere

Let $D$ be the closed radius-five disk in the plane. Choose a smooth
simple arc $C$ parametrized by arc length, going from $(-3,-1/2)$
horizontally to $(3/2,-1/2)$, bending in the half-plane $x\ge3/2$
to $(3/2,1/2)$, then going horizontally back to $(-3,1/2)$.
It can be taken inside the radius-four disk with a smooth extension at
both endpoints. For example, prescribe tangent angle on the bend on
$[0,1]$ as $\pi$ times the normalized integral of a positive smooth
bump flat at the ends and symmetric about $1/2$. Choose the bump close
in integral norm to the constant one, so the integral of the sine of
the angle is greater than $1/2$. Scale the arc length of this bend by
the reciprocal of that integral. Symmetry gives zero horizontal
displacement and the horizontal coordinate increases and then decreases.

Reparametrize by a smooth increasing diffeomorphism $u$ from
$[-5,5]$ to the arc-length interval. On

$$
 I_i=\{x:|x-c_i|\le 5/(4\lambda)\},\quad
 c_0=-1/2,\quad c_1=1/2,\quad e_0=1,\quad e_1=-1,
$$

require $C(u(x))=(e_i\lambda(x-c_i),c_i)$.
On $[-5,-1]$ and $[1,5]$ take $u'=1/20$.
These prescriptions have strictly ordered images. On each gap choose a
positive smooth derivative with the required endpoint values, constant
near the endpoints, and with prescribed integral. This is possible by
taking the end collars short and adding a nonnegative interior bump.

Writing $J$ for rotation through a positive right angle, put

$$
 E(x,y)=C(u(x))+\lambda^{-1}y\,J C'(u(x)).
$$

This embeds a neighborhood of $D$ into its interior for large $B$.
Indeed the normal coordinate map of the fixed extended arc is locally
invertible at width zero and injective for sufficiently small uniform
width by compactness. Otherwise two colliding preimages at widths
tending to zero would limit to the same point of the arc, contradicting
local injectivity. Orientation is positive. On the indicated strips
the formula is exactly

$$
 E(x,y)=(e_i\lambda(x-c_i),\ c_i+e_i\lambda^{-1}y).
 \tag{1}
$$

Outside their union the first coordinate has absolute value greater
than $6/5$, by the horizontal portions and the position of the bend.
Both caps $|x|\ge1$ map into $x<-2$, and on the left cap the map
is a strict contraction.

Extend $E$ on $D$ to an orientation-preserving sphere
diffeomorphism $P_0$ as follows. For sufficiently small $d>0$
there is a diffeomorphism $H$ supported in the interior of $D$
such that $H(dz)=E(z)$ for $z\in D$. To see this, join the
embeddings $dz$ and $E(z)$ by an isotopy inside that interior.
Translate the small disk to $E(0)$, use
$E(0)+dA_t z$ where $A_t$ joins the identity to $DE(0)$ in
the positive-determinant matrices (rotate and vary the positive singular
values), then interpolate to $E(dz)$. The last interpolation is through
embeddings since its derivative divided by $d$ is uniformly close to
$DE(0)$ on a slightly enlarged disk. Finish with $E(sz)$,
$d\le s\le1$. Use smooth time parametrizations flat at joins.
For each moving embedding $F_t$, push its velocity forward to
$F_t(z)$, multiplied by a smooth cutoff in $z$ equal to one on
$D$ and supported in the enlarged disk, and extend by zero. The
time-one map of this smooth time-dependent field is the required $H$.
Set $P_0(z)=H(dz)$ on the plane and fix infinity. In inverted coordinates
at infinity this is multiplication by $1/d$.

### 1.2. The entire nonwandering set under perturbation

For any sufficiently close $C^1$ diffeomorphism $P$, the disk maps
strictly inside itself, the two caps map strictly into the left cap, and
the left cap is contracting. There is a unique attracting fixed point
there by contraction. Infinity has a small closed neighborhood on which
$P^{-1}$ maps strictly inside and contracts, giving one repelling fixed
point. All other points outside $D$ eventually enter its interior.
Indeed for $P_0$ on any compact annulus from radius five to a large
radius, points either enter the disk interior or decrease in radius
by a uniformly positive amount. This follows from the scaling formula,
including when the scaled point is on the disk boundary. These open
alternatives persist on that compact annulus, with a smaller bound.
Within the neighborhood of infinity any orbit staying there forever
belongs to the intersection of the inverse iterates of that neighborhood,
a singleton. Once outside, it cannot reenter by inverse trapping.

An exterior point which enters the open disk is wandering. A small
neighborhood disjoint from the disk enters the trapping disk in a fixed
finite number of steps, and can be shrunk to avoid the earlier returns
because the point is not periodic. At the disk boundary, which maps
strictly inside, take a neighborhood disjoint from the compact image of
the disk and mapping into its interior. Shrink it to avoid its first
image, after which all later images lie in the compact disk image.

Inside $D$, any point not following the two strips for all future
times eventually enters the left cap, by the strict margin outside the
strips. Points converging to the sink other than the sink are wandering.
Indeed take a smaller trapping neighborhood of the sink missing the point,
use continuity for the finite time until entry, and shrink the original
neighborhood to avoid the finitely many earlier returns. Nonwandering
points form an invariant set for a homeomorphism. It follows that besides
the two fixed points they must have full orbits in the strips. Such
orbits have $|y|<3/4$ by (1) and proximity. The same argument applies
to boundary points of the strips that escape on the next step.

Here and below put $Q=[-1,1]^2$. On each strip for $|y|\le1$
one can solve $P(x,y)=(x',y')$ for $x,y'$ given
$(x',y)\in Q$, obtaining

$$
 (x,y')=G_i(x',y).
$$

The first component of $P$ is strictly monotone in $x$ with
endpoint values covering $[-1,1]$ with margin. Formula (1) and
implicit differentiation give $G_i(Q)\subset(-3/4,3/4)^2$,
with first coordinate in the interior of $I_i$, and
$\operatorname{Lip}G_i\le\theta$, after shrinking the neighborhood.
When $P$ is $C^{1,b}$ here so are these maps. We may require
the Lipschitz constants for $P$ between points of a common strip in
$Q$ and for $P^{-1}$ between points of its image to be at most
$\Lambda$. For the latter, the linear part in (1) has minimum expansion
$1/\lambda$ and the perturbation on the convex strip can have
Lipschitz constant less than $1/(2\lambda)$.

For every $\omega\in\Sigma=\{0,1\}^{\mathbb{Z}}$ the equations

$$
 (x_k,y_{k+1})=G_{\omega_k}(x_{k+1},y_k),\qquad k\in\mathbb{Z},
 \tag{2}
$$

have a unique solution $z_k=(x_k,y_k)\in Q$. The right sides,
reindexed as the left sides, are a contraction on the closed space of
such sequences in the supremum norm. The coding
$\pi(\omega)=z_0$ intertwines the left shift $S$ with $P$.
If two sequences agree on $[-m,m]$, then $m$ contraction
iterations starting from the same sequence agree at zero, giving
distance at most $4\theta^m$ there. More particularly a change of
one symbol at $j$ gives

$$
 |\Delta z_k|\le C\theta^{|k-j|}.
 \tag{3}
$$

Indeed each iteration uses only adjacent coordinates and symbols
at the output index and its predecessor. Conversely, if symbols
differ somewhere in $[-m,m]$, then

$$
 |\Delta z_0|\ge c \Lambda^{-m} \quad (c>0).
 \tag{4}
$$

For a first difference forward, iterate on equal branches up to the
separated vertical strips. For a first difference backward at $-j$,
the two points at $-j+1$ are already in separated horizontal image
strips by (1), and only $j-1$ inverse steps on equal branches are
needed to compare with time zero. The case of different current
symbols follows directly from the vertical separation.

Consequently $K=\pi(\Sigma)$ is compact, conjugate to the full
two-shift, and locally maximal by (2) and the strict strip margins.
Periodic points are dense by repeating finite words and a dense forward
orbit is obtained by concatenating all finite words. Thus all of $K$
is nonwandering. It is hyperbolic. On these strips $DP$ is close to
$\operatorname{diag}(e_i\lambda,e_i/\lambda)$. Vectors of slope at
most one in absolute value map into the same cone with norm expansion
at least $\lambda/2$. The map on slopes has derivative of absolute
value $|\det DP|/|(DP)_{11}+(DP)_{12}s|^2<1/2$ for $|s|\le1$.
Transporting such cones from increasingly remote past points gives
nested slope intervals shrinking uniformly to a single continuous
invariant expanding line. The inverse matrices give the same construction
in the other cone from the future, producing the contracting line.
The images are strictly interior, so the lines are transverse.

### 1.3. Passage to vector fields

Form the closed mapping torus of $P_0$, identifying $(z,1)$
with $(P_0 z,0)$ on $S^2\times[0,1]$. Near its unit vertical
field every field has positive phase speed. With phase $t\in[0,1]$
and physical time $s$, write the field as

$$
 \frac{dy}{dt}=f(y,t),\qquad \frac{ds}{dt}=q(y,t)>0,
 \qquad X=(f,1)/q.
 \tag{5}
$$

Here $y$ denotes the whole point of the sphere. If $Y_t(z)$
solves the first equation from $z$, the return map and return time are

$$
 P=P_0\circ Y_1,\qquad \tau(z)=\int_0^1 q(Y_t(z),t)\,dt .
 \tag{6}
$$

They are close in $C^1$ to $P_0,1$, by the equation and its
variational equation. In particular the preceding description holds
on a nonempty open neighborhood $\mathcal U$ in the topology in
the theorem. We shrink it below only by strict bounds which hold at
the vertical field.

The flow is the suspension of $P$ under $\tau$, via elapsed
physical time since the section. Its nonwandering set is the suspension
of the three pieces just described. Section wandering gives flow
wandering by using a short open flow box over a wandering neighborhood
and the bounded roof, and the converse here follows from dense periodic
points. Local maximality lifts by excluding the closed complement of a
section isolating neighborhood at phase zero. Transitivity lifts by
taking a dense forward section orbit. Hyperbolicity lifts as well.
In section and elapsed-time coordinates the derivative at a crossing
including the roof correction is
$(v,u)\mapsto(DP\,v,u-D\tau\,v)$. On contracting vectors take
$u=\sum_{j\ge0}D\tau(P^j z)DP^j v$, and on expanding vectors take
$u=-\sum_{j<0}D\tau(P^j z)DP^j v$. These uniformly convergent graph
maps are invariant by shifting the sums and give the same contraction
and expansion up to bounded factors. Transport between sections has
bounded derivative and inverse derivative and the return times are
bounded above and away from zero. The remaining line is the flow line.
This proves Axiom A throughout $\mathcal U$, with a single nontrivial
spectral component, the suspension over $K$.

## 2. Gaining regularity of the return data

**Lemma.** Given any field in $\mathcal U$, an arbitrarily small
$C^{1,a}$ perturbation within $\mathcal U$ makes both functions in
(6) of class $C^{1,b}$ on a neighborhood of $Q$.

**Proof.** Use the plane chart. Throughout the phase interval the
trajectories starting even on $[-2,2]^2$ stay in a fixed compact
part of this chart, by proximity to the vertical field. We may use
smooth spatial cutoffs equal to one on a larger region containing
all these paths, extending $f,q$ for the following estimates to
bounded functions on the plane with bounded $C^{1,a}$ norms.
Only $f$ is to be changed, by a spatially constant addition on the
region in question, cut off to zero away from it. Take a fixed small
$\epsilon>0$. For $h=2^{-n}$, $n\ge1$, split the phase interval
into $h^{-1}$ cells. On cell $k$ add

$$
 \xi_n(t)=\epsilon h^3\psi((t-kh)/h)\,Z_{n,k},\qquad
 \psi(v)=v^2(1-v)^2,\quad 0\le v\le1,
$$

where all the vectors $Z_{n,k}$ are independent uniform samples
from $[-1,1]^2$. Use the sum of the additions at all scales.
Each contribution vanishes to first order at the phase endpoints and
has derivative of Lipschitz constant $O(\epsilon h)$, since values
and first derivatives match at cell boundaries. The sum and its
first derivative therefore vanish there as well. After multiplication
by the spatial cutoff and by $1/q$, the change of vector field
extends through the gluing with zero first jet and norm
$O(\epsilon)$ in $C^{1,a}$. In a chart crossing the seam the
Hölder estimate across the two sides follows by comparison with that
zero jet. All realizations are allowed for small enough $\epsilon$.
In the rest of the proof $Y_t$ denotes the perturbed solution.

For any scalar entry $g$ of the original $D_y f$ or $D_y q$ let

$$
 \delta=h^{12},\qquad
 g_n=g*\rho_{\delta/4096}-g*\rho_\delta ,
$$

with convolution in space only and a smooth nonnegative unit-mass
mollifier supported in the unit ball, dilated to the indicated radius.
These pieces telescope to $g$ after adding the initial low-frequency
term $g*\rho_{2^{-12}}$. Uniform spatial Hölder continuity and the
zero integral of the derivative of a mollifier give

$$
 \|g_n\|_{\mathrm{sup}}\le C h^6,\qquad
 \operatorname{Lip}_y g_n\le C h^{-6}.
 \tag{7}
$$

We will prove that almost surely

$$
 \sup_{z\in[-2,2]^2,\ 0\le t\le1}
 \left|\int_0^t g_n(Y_u(z),u)\,du\right|\le C h^{25/4}
 \quad\text{for all } n .
 \tag{8}
$$

The constant in (8) may depend on the realization.

Fix $n,z$. Condition on all the other scales, and reveal the current
scale one cell at a time. At entry to a cell the position is fixed by
the past. At $t=kh+vh$ the position as a function of the new
vector $w=Z_{n,k}$ has derivative

$$
 D_w Y_t=r(I+O(h)),\qquad
 r=\epsilon h^4\int_0^v\psi(s)\,ds .
 \tag{9}
$$

In fact the inhomogeneous variational equation integrates
$\epsilon h^3\psi((u-kh)/h)I$ against the fundamental matrix from
$u$ to $t$, which differs from the identity by $O(h)$ since the
coefficient $D_y f$ is uniformly bounded. The other additions are
spatially constant here. This proves (9) uniformly in all choices.

For $v>0$, subtract the position for $w=0$ and divide by $r$.
The resulting map of the square is the identity plus a function
vanishing at zero with Lipschitz constant $O(h)$. For small $h$
it is injective, has determinant $1+O(h)$, and its image lies in a
square enlarged by $O(h)$. Its image differs in area from the
original square by $O(h)$ in symmetric difference, since its area
is $4+O(h)$ by change of variables. Thus before normalization the
law of $Y_t$ differs in total variation by $O(h)$ from uniform
measure on a translated square of radius $r$.

The average of $g_n(\cdot,t)$ on any such square is bounded in
absolute value by $C\delta/r$. Indeed translating the square by
distance at most $\delta$ changes its indicator in integral norm
by at most $C r\delta$ when $\delta\le r$, and the trivial bound
suffices otherwise. Apply this to the two mollifications of the
bounded $g$. For $v\ge h^{1/4}$ we have
$r\ge c\epsilon h^{19/4}$, using the integral of $\psi$ on
$[0,v/2]$. Hence the conditional mean of $g_n(Y_t,t)$ on that
part of the cell is bounded by

$$
 C_\epsilon h^{29/4}+Ch\|g_n\|_{\mathrm{sup}}\le C_\epsilon h^7.
$$

For the initial fraction $h^{1/4}$ use (7). Integrating, the
conditional mean of a cell integral is bounded by $C_\epsilon h^{29/4}$,
whereas its absolute value is bounded by $Ch^7$. The sum of the
conditional means over any prefix of cells costs at most
$C_\epsilon h^{25/4}$.

Subtract these means to obtain martingale differences of size at most
$A h^7$. For any fixed prefix, the probability that their sum exceeds
$h^{25/4}$ in absolute value is bounded by
$2\exp(-c h^{-1/2})$. Indeed a conditionally centered variable bounded
by $D$ has conditional exponential moment at parameter $p$ at most
$\cosh(pD)\le\exp(p^2D^2/2)$ by the chord bound for the exponential.
Iterate and optimize the exponential Markov bound in both signs,
using at most $h^{-1}$ increments. The bound is uniform in the other
scales, so it holds unconditionally.

Take the union over all prefixes, the finitely many entries $g$,
and a spatial $h^{13}$-net of $O(h^{-26})$ starting points. The
resulting bounds are summable in $n$, so almost surely there are
only finitely many failures, by the union bound on tails. A partial
last cell costs $Ch^7$, and moving off the net costs at most $Ch^7$
by (7) and the uniform Lipschitz bound for $Y_t$ in the initial
point. This proves (8) with the finitely many exceptional scales
absorbed into the constant.

Fix such a realization. The primitives in (8) have spatial Lipschitz
constant at most $Ch^{-6}$. Bounding their differences by the
minimum of twice the supremum and the Lipschitz estimate gives Hölder
seminorm of exponent $b$ at most

$$
 C h^{(25/4)(1-b)-6b}=C h^{15/512}.
$$

These bounds are summable. It follows that the primitives of
$D_y f(Y_t(z),t)$ and $D_y q(Y_t(z),t)$ are $b$-Hölder in $z$,
uniformly in upper integration time.

For clarity, this assertion about primitives suffices even though the
variational equation is multiplicative. Write
$A_z(t)=D_y f(Y_t(z),t)$ and $J_z(t)=D_z Y_t(z)$.
Then $J_z'=A_z J_z,\ J_z(0)=I$, so both $J_z$ and its time
derivative are bounded uniformly. For a second starting point $w$,
integration by parts against the primitive of $A_z-A_w$ gives

$$
 \sup_{t\le1}\left|\int_0^t(A_z-A_w)J_w\,du\right|
 \le C |z-w|^b .
$$

Subtracting the two integral equations and iterating the resulting
inequality with coefficient $\sup|A_z|$ gives
$\sup_t|J_z-J_w|\le C|z-w|^b$, since the iterated time integrals
are bounded by the exponential series. The same integration by parts
with $D_yq$ in place of $A$, together with this last bound, gives
the $b$-Hölder estimate for
$D\tau(z)=\int_0^1 D_yq(Y_t(z),t)J_z(t)\,dt$.
Composition with the smooth $P_0$ gives it for $DP$ as well. This
proves the lemma. $\square$

## 3. Cancellation on a two-sided cylinder

Fix the field just obtained. We need the extra regularity only on the
section. Let $R(\omega)=\tau(\pi\omega)$. For two sites $0,n$
with $n\ge1$, freeze all other symbols arbitrarily and take the
alternating sum $\Delta$ over the four choices at these two sites,
with signs $+,-,-,+$ in the order $11,10,01,00$.
We claim

$$
 \sum_{k\in\mathbb{Z}}|\Delta(R\circ S^k)|
 \le C(n+1)\theta^{(1+b)n/2}.
 \tag{10}
$$

Here is the elementary estimate behind the claim. For four points in
a convex domain suppose the two pairs of opposite edge lengths are
bounded by $d$ and $e$, respectively. For a $C^{1,b}$ map $F$
with derivative norm at most $A$ and derivative Hölder seminorm
at most $H$,

$$
 |\Delta F|\le A|\Delta z|+H\min(d e^b,e d^b).
 \tag{11}
$$

Integrate the derivative along the first pair of edges parametrized
linearly in matching directions. The difference of the edge vectors
is the mixed difference of points, and corresponding points on the
two edges are at distance at most $e$. This gives the first product,
and exchanging pairs gives the other. In particular the minimum is at
most $(de)^{(1+b)/2}$.

Set $M=\sup_k|\Delta z_k|$, which is finite. At any equation (2)
with $k\ne0,n$ the branch is fixed. For its inputs the bounds in
(3) give $d\le C\theta^{|k|}$ and $e\le C\theta^{|k-n|}$, absorbing
a factor $\theta^{-1}$ for the neighboring index. The mixed input
norm is at most $M$. Since $|k|+|k-n|\ge n$, (11) bounds the
mixed output by $\theta M+C\theta^{(1+b)n/2}$. At $k=0,n$
use only the two differences due to the *other* site in the output,
which are $O(\theta^{n-1})$ by (3). These are bounded by a constant
times $\theta^{(1+b)n/2}$. Every coordinate is an output, hence

$$
 M\le\theta M+C\theta^{(1+b)n/2},\qquad
 M\le\frac{C}{1-\theta}\theta^{(1+b)n/2}.
$$

Apply (11) to $\tau(z_k)$ for $0\le k\le n$. For $k<0$
use the single-site estimate due to site $n$, and for $k>n$
that due to site zero. The outer sums are $O(\theta^n)$ by (3),
proving (10).

## 4. Centering the interactions

For integers $i\le j$ let $F_{i,j}(\omega)$ be $R$ evaluated
with the symbols on $[i,j]$ retained and all other symbols set to
zero. Put $F_{i,j}=R_*:=R(0^{\mathbb{Z}})$ for every empty interval.
Define

$$
 D_{i,j}=F_{i,j}-F_{i+1,j}-F_{i,j-1}+F_{i+1,j-1}.
$$

For a singleton this is $F_{i,i}-R_*$. The finite identity

$$
 \sum_{p\le i\le j\le q}D_{i,j}=F_{p,q}-R_*
 \tag{12}
$$

follows by summing first in $i$, leaving $F_{p,j}-F_{p,j-1}$,
and then in $j$. By applying (3) at whichever endpoint is farther
from zero,

$$
 \|D_{i,j}\|_{\mathrm{sup}}\le C\|D\tau\|_{\mathrm{sup},Q}
          \theta^{\max(|i|,|j|)} .
 \tag{13}
$$

This includes singleton intervals. Thus the series over all intervals
converges absolutely in the uniform norm, even with an additional
factor $1+|i|+|j|$. By (12) its sum is $R-R_*$.

Let $c=\lfloor(i+j)/2\rfloor$ and replace each term $D_{i,j}$
by $D_{i,j}\circ S^{-c}$. The old term minus the new one is
$u_{i,j}-u_{i,j}\circ S$, for a signed finite sum of translates
of $D_{i,j}$ with norm at most $|c|\|D_{i,j}\|_{\mathrm{sup}}$.
This follows by telescoping consecutive translates, in either direction.
The transfer functions therefore sum to a continuous function $u$.
Group the centered terms by span $n=j-i$, and denote their sum by
$H_n$. We have exactly

$$
 R=R_*+\sum_{n\ge0}H_n+u-u\circ S.
 \tag{14}
$$

For $m=\lfloor n/2\rfloor$ the term $H_n$ depends only on
the block $[-m,n-m]$. It satisfies, for $n\ge1$,

$$
 \|H_n\|_{\mathrm{sup}}\le C(n+1)\theta^{(1+b)n/2}.
 \tag{15}
$$

To see this, fix that block. If either endpoint is zero, the grouped
terms vanish. Otherwise form four sequences with this interior, the
four endpoint choices, and zeros elsewhere. Each summand in $H_n$
evaluates the alternating difference of $R$ on those four sequences
translated to put the block on $[i,i+n]$. As $i$ varies this runs
over all shift iterates exactly once. Equation (10), translated by
the fixed offset of the endpoints, proves (15).

We may assume every function $T_N=R_*+\sum_{n=0}^N H_n$ is greater
than $1/2$. Indeed (13) bounds the sum of the suprema of all centered
terms by a fixed multiple of $\|D\tau\|_{\mathrm{sup},Q}$, with constants
depending only on the original uniform contraction bounds. We impose
this smallness and $R_*>3/4$ on $\mathcal U$ via (6) before any
perturbation, taking the perturbations small enough to stay there.

## 5. Realizing the tail removal in the given topology

A function on $K$ of the coding block $[-l,l]$ with absolute
value bounded by $A$ has a smooth extension to the plane, supported
in the interior of $Q$, with

$$
 \|\text{extension}\|_{C^{1,a}}\le C A \Lambda^{(1+a)l}.
 \tag{16}
$$

Indeed distinct block pieces are compact and separated by $c\Lambda^{-l}$
by (4), and $K$ stays a positive distance from the boundary. Put
each value on a neighborhood of radius $2r_l$ of its piece and
zero elsewhere, with $r_l=c' \Lambda^{-l}$ for a sufficiently small
fixed $c'>0$. The neighborhoods are disjoint. Convolve this bounded
function with a smooth unit-mass mollifier of radius $r_l$.
It agrees on $K$, and the first and second derivatives are bounded
by $CA/r_l$ and $CA/r_l^2$. Splitting distances at $r_l$ gives
(16) without any factor counting the pieces.

Extend $H_n$ via $\pi$ by (16) with $l=\lceil n/2\rceil$,
writing the extension as $\widehat H_n$. By (15) the series
$\sum_{n\ge1}\widehat H_n$ converges absolutely in $C^{1,a}$,
since, with the above parameters,

$$
 \theta^{1+b}\Lambda^{1+a}
 = B^{-1023\cdot193/128+1025\cdot3/2}=B^{-639/128}<1 .
 \tag{17}
$$

Indeed even after a factor $n+1$ the terms are dominated by a
geometric sequence to the power $n/2$, up to that polynomial and
a fixed factor for rounding $l$.

Choose $N$ large enough that subtracting the extended tail costs as
little as desired. For this fixed $N$, round the finitely many
values of $T_N$ to positive multiples of $1/p$, with $p$ a
sufficiently large positive integer. Denote the resulting function by
$T$. The difference $T-T_N$ has a smooth extension $V$ of
arbitrarily small $C^{1,a}$ norm by (16) with the now fixed block
size. Put

$$
 W=V-\sum_{n>N}\widehat H_n .
$$

It is arbitrarily small in $C^{1,a}$, is supported in the interior
of $Q$ with a uniform collar, and by (14)

$$
 R+W\circ\pi=T+u-u\circ S.
 \tag{18}
$$

For the fixed field of Section 2, change $q$ in (5) to

$$
 q'(y,t)=q(y,t)+\chi(t)\,W(Y_t^{-1}(y))
 \tag{19}
$$

with a smooth nonnegative unit-integral function $\chi$ supported
in $(0,1)$, extending $W$ by zero on the sphere. Keep $f$
fixed. The maps $(y,t)\mapsto Y_t^{-1}(y)$ are jointly
$C^{1,a}$. Indeed the variational equation and the spatial
Hölder bound for $D_y f$ give spatial exponent $a$ for $D_zY_t$
by subtraction and the exponential series bound. This derivative
is Lipschitz in $t$, and $\partial_t Y_t$ is jointly Lipschitz by
the equation on compact charts. Differentiating the inverse gives
the same Hölder bounds since the matrices are uniformly invertible.
Here $f$ includes the perturbation of Section 2. Thus composition
in (19) is bounded in $C^{1,a}$ for this fixed field. The perturbation
vanishes near the seam, $q'$ stays positive, and multiplication and
reciprocation away from zero preserve the norm estimates by the
product and chain rules. This gives an arbitrarily small perturbation
of the vector field itself. Equation (6) gives exactly the same
return map and the new roof $\tau+W$. The final field can therefore
be taken in any prescribed neighborhood of the starting field.

## 6. A Gibbs equilibrium measure and failure of mixing

By (18), in suspension notation the map
$(\omega,s)\mapsto(\omega,s-u(\omega))$ gives a time-preserving
homeomorphism to the suspension under $T$. Indeed the relation
identifying the top with the next bottom is respected by (18) and
adding $u$ gives the inverse, using real time coordinates modulo
the roof relation.

We verify directly that there is a Gibbs equilibrium measure for
the zero potential, to make the measure quantifier explicit. Recode
the full shift by overlapping words on a fixed centered window large
enough to determine $T$, of length at least three. Consecutive words
must overlap in all but one symbol. For each word $w$ introduce a
chain of $pT(w)$ states, traversed in order, with transitions from
the last to the first state of each allowed successor word.
The graph is finite and strongly connected. Subdividing each roof
interval according to this chain identifies the flow with the constant
roof suspension of height $\ell=1/p$ over its two-sided path shift.
Every path recovers the sequence of words by visiting their first
states, with bounded gaps, so this description is invertible. The
maps are continuous on the finitely many closed roof pieces and agree
at the identified endpoints, giving a homeomorphism.

Write $A$ for the zero-one adjacency matrix. There are positive
right and left eigenvectors $v,w$ with common eigenvalue
$\rho\ge1$, normalized by $\sum_i w_i v_i=1$. Here is one proof.
The series $\sum_{j\ge0}s^j A^j\mathbf{1}$ has positive finite radius
$r_0\le1$ by the maximum and minimum row sums. Its norm tends to
infinity as $s\uparrow r_0$. Otherwise its finite limit $v_0$
satisfies $r_0Av_0=v_0-\mathbf{1}\le c v_0$ for some $c<1$, forcing
convergence beyond $r_0$ by iteration. A subsequential limit of
the normalized sums is a nonnegative eigenvector of eigenvalue
$1/r_0$, strictly positive by connectivity. Apply the same argument
to the transpose. Pairing the two vectors shows their eigenvalues
coincide.

Take the stationary chain with state probabilities $w_i v_i$ and
transition probabilities $A_{ij}v_j/(\rho v_i)$. The eigenvector
relations give both normalization and stationarity. Its path measure
$\nu$ assigns each allowed length-$k$ string probability
$w_{i_1}v_{i_k}\rho^{-(k-1)}$, by multiplication. In particular
all such cylinders have probability between fixed positive multiples
of $\rho^{-k}$, and their number is at most $C\rho^k$.
Use $\nu$ times normalized Lebesgue measure in the half-open phase
interval. This probability is invariant under all flow times by
stationarity and the decomposition of a phase translation at the seam.

For the zero potential, equilibrium means maximizing the entropy of
the time-one map among invariant flow probabilities. On half-open
coordinates that map is the $p$-th shift power with phase fixed.
For any invariant probability the partition by a finite coordinate
window and finitely many phase intervals has entropy rate at most
$p\log\rho$. Its first $j$ iterations are determined by at most
$pj+O(1)$ consecutive symbols and the fixed phase partition, giving
at most $C'\rho^{pj}$ possibilities. This upper bound holds for
every finite measurable partition. In detail, the finite unions of
cylinder times interval rectangles form a generating algebra, so a
finite partition can be approximated in probability by a labeled
partition in that algebra. Indeed the sets approximable in measure
form a sigma algebra by truncating countable unions, and overlaps in
finitely many approximations can be resolved in order. For $k$
labels and error probability $\eta$, the additional entropy per
iterate is at most
$-\eta\log\eta-(1-\eta)\log(1-\eta)+\eta\log k$.
One can encode the true labels by the approximate labels, the error
indicators, and the correct labels at the errors. The bound follows
by the entropy chain rule and that conditioning decreases entropy
(the latter by concavity of entropy), then invariance. Letting $\eta$
decrease to zero proves the bound. For our probability, observing
$p$ consecutive symbols at each iteration yields $pj$ symbols
with string probabilities at most $C\rho^{-pj}$, hence entropy at
least $pj\log\rho-\log C$. This proves maximality.

For completeness the Gibbs bounds hold in the flow metric. For any
fixed sufficiently small radius, the probability of staying that
close to a given orbit over $[0,t]$ is comparable, with constants
independent of the orbit and $t$, to $\rho^{-pt}$.
For the lower bound it suffices to match the reference symbols on
$[-k,\lceil pt\rceil+k+1]$ and to start within a fixed small phase
distance in the same half-open interval. For large enough fixed $k$
this follows by uniform continuity of the suspension projection from
the path space times $[-\ell,2\ell]$, using the same integer shift
of both representatives at each instant. The allowed initial phases
have length bounded below, including near the ends. For the upper
bound sample every time the reference reaches phase $\ell/2$.
At those times its current symbol must match the other current
symbol, since the compact midlevel for one symbol is disjoint from
the compact full closed roof pieces of every other symbol. These
are $pt+O(1)$ consecutive constraints, with an index offset of
at most one, constant at all samples because the roof is constant.
The cylinder estimates give both bounds. They persist under transport
to the original compact component by uniform continuity in both
directions. A maximal set separated at any sufficiently small radius
in the orbit metric on $[0,t]$ has cardinality comparable to
$\rho^{pt}$. Its half-radius balls are disjoint and its doubled-radius
balls cover, so both bounds follow by adding their probabilities.
Thus the topological pressure for the zero potential is $p\log\rho$,
as required for the Gibbs bounds.

Finally the continuous phase function
$F([x,s])=\exp(2\pi\mathrm{i} p s)$ in the constant roof model has
absolute value one and transforms by multiplication by
$\exp(2\pi\mathrm{i} p t)$. Its integral under any flow-invariant
probability is zero, and its correlation with its conjugate has
absolute value one at every time. Continuous observables here would
be mixing if the asserted estimate held for Lipschitz observables.
Indeed continuous real functions on the compact component are uniform
limits of Lipschitz functions, for example by taking the infima of
$f(y)+j\,d(x,y)$ over $y$ there as $j$ increases without bound, which also
gives ambient extensions. Uniform approximation controls both terms
in the correlation uniformly in time, and complex functions follow
by linearity. Transporting $F$ back therefore contradicts the
asserted estimate for the Gibbs equilibrium probability just built.

Starting at any field of $\mathcal U$, the two changes in Sections
2 and 5 can each be arbitrarily small. The failures are consequently
dense in this nonempty open set of Axiom A fields. An open dense set of
successes would intersect it in a nonempty open set containing a
failure. This contradiction proves the result. $\square$

### Scope of the topology

The first perturbation in this proof is small in the vector field
norm. The argument uses only $C^1$ closeness of its return data.
Full $C^{1,a}$ closeness of those data does not follow from the
estimates and is unnecessary. In particular the result is compatible
with the stable weak mixing theorem [2] where the base is fixed and the
roof itself varies in the $C^{1,a}$ norm.

The distinction is already visible in a product chart. In (5) take
$q=1+\eta(t)|x|^{3/2}$ near $x=0$, where $x$ is one spatial
coordinate and $\eta$ is a nonnegative unit-integral smooth bump
inside the phase interval. Add a horizontal velocity of size $\delta$
times an earlier unit-integral bump to the zero horizontal field $f$.
Use spatial cutoffs equal to one on the smaller chart. This is a
vector-field change of order $\delta$ in $C^{1,1/2}$, while the
return time there changes from $1+|x|^{3/2}$ to
$1+|x+\delta|^{3/2}$. At $x=0,\delta$ the difference of their
derivatives has Hölder quotient $(3/2)(2-\sqrt 2)$, independent
of $\delta>0$ small.

If one uses the smaller closure of smooth fields in the indicated
Hölder norm, the same conclusion holds in its relative topology.
First approximate in that closure by a smooth field in the open
neighborhood. Its return data already have the regularity needed in
Section 3. In Section 5 the perturbation $W$ is a norm limit of
smooth functions. Applying (19) with the fixed smooth field and
these smooth approximations, then using the norm estimates there,
shows that the resulting field still belongs to the closure.

## References

[1] D. Dolgopyat. Prevalence of rapid mixing II. Topological prevalence.
Ergodic Theory and Dynamical Systems 20 (2000), 1045–1059. See Conjecture 1 and the remarks following Theorem 1.1.

[2] M. Field, I. Melbourne and A. Török. Stable ergodicity for smooth compact Lie group extensions of hyperbolic basic sets.
Ergodic Theory and Dynamical Systems 25 (2005), 517–551. See Theorem 1.9 and Section 1.4.

[3] M. Field, I. Melbourne and A. Török. Stability of mixing and rapid mixing for hyperbolic flows.
Annals of Mathematics 166 (2007), 269–291. See Theorems 1.3 and 1.6 and Remark 1.7.
