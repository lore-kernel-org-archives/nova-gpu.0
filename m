Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291511;
	b=1WKVhNjNWbz6myPTqIvx4M0Lb6f1Y5RHVbJSyAXlzklXedgt+wcEAaDrneR5Se4/oar3
	 FETskLK+5Cozn3eSTDjzD57oc3Thav0tC8bK7U52wYPZW9KxqFKxEF8lqxpjHDs75IpHk
	 HlTh5YG5rtHZPuPQqrkgr37VbUQfNgcWYiSK6w2akzcEW5taGQauzKTqRouqZ00Vg17ij
	 OslWFH2RclDtgJo/mCJKbhWmyIeajZKgYgxhBog4fHCDyBv7Q3+Yeez7k8pK2677r8wuy
	 uUC1ycztA5GP7cT874egJ95mxnyd8U6Es32p913eN6lnM5NT0Y724dDuwft0rP1hgtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291511;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DIBziq7d9d6ikOoIdmYAEMvagPLADB1NX9iyk2emrFo=;
	b=ITYkN/9uUB9bjRZP6KkBMtSCc6Ipz7DX9On4lAJUV9Nns2d+43YBR7+Gx0UkYBzjeIQm
	 VARgKWFr1/rEAC/xDgmnDs3N+6xmYhK7rMDhXtMrPRz4Nu86a59Bkm1ITQiclI+wVpMQ3
	 9xvz3Yd3OGxQlqvSwvXbinlNyzG2wcbZ6F0sHwp+USB62RnMi6bM/zOK6XbimOJ4OXxQ/
	 VFbcRu5MZxUmjJIF6K/CaV5drY5CBJSct9P0Jh6izWmbvr+Ez9F2BaAFMCaVFJxZ5GF+4
	 KG+PTSSgZtP9D7Vusw1S6MUHOkVlAfoe10G/2D7TZ41kKCvLLA3E747ZFWTbhE4pQaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEYKJMDZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BE1606A32F
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 23:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEYKJMDZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F68B1F00936;
	Mon, 14 Dec 2026 23:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291511;
	bh=DIBziq7d9d6ikOoIdmYAEMvagPLADB1NX9iyk2emrFo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VEYKJMDZLmG4tfsMMWpNvdui/TtyYcoUX4IF2CyXMj/2kJEXLTaD7HPT8Esq95BGg
	 bPJG031mpHGWEGytq8P9R+v85MQuXuVtJPIcVP6oiN0lhvWIOwnkPiSMVazTzCjAKh
	 wYX94eOJuzjN/AUBibRRJsqrfNQjpfHksEzg4naIdZHGKHLSe4CJ9VliuS/8rgAwaW
	 oLd428lEu1emyFrPMH82dyX1jIsNdO6MZitl90KQb8dDLROqPd2YlgScVkUe3YOxLR
	 IVhmRdx71Vtyw9vbqYIRBB5zdcqFJJGAhiXSsLkcXZsrAsJXCqYIq4lfZu/cPEZS0H
	 us4ZLBo5v/iPg==
Message-ID: <sashiko-outbox-269622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/4] gpu: nova-core: add a revocable gate for the
 GPU API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Timur Tabi" <ttabi@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alexandre
 Courbot" <acourbot@nvidia.com>, jhubbard@nvidia.com, ecourtney@nvidia.com, nova-gpu@lists.linux.dev
In-Reply-To: <20261214232400.2459837-4-ttabi@nvidia.com>
References: <20261214232400.2459837-1-ttabi@nvidia.com>
 <20261214232400.2459837-4-ttabi@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 23:38:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] gpu: nova-core: driver-local unsafe SRCU gate duplicates kernel
  revocable
- [Low] gpu: nova-core: GpuGate::with_gpu() hardcodes Result<KVec<u8>>
  return type
--

commit 57f3cd4ec003872da971ae5aab133e3667974758
Author: Timur Tabi <ttabi@nvidia.com>

gpu: nova-core: add a revocable gate for the GPU API

This commit adds GpuGate and GpuGateOwner, an SRCU-backed revocable gate
that lets character device file descriptors access NovaCoreApi while the
PCI device is bound and waits for in-flight callers during unbind.

> diff --git a/drivers/gpu/nova-core/gate.rs b/drivers/gpu/nova-core/gate.rs
> new file mode 100644
> index 0000000000000..4b8bf79b330e9
> --- /dev/null
> +++ b/drivers/gpu/nova-core/gate.rs
> @@ -0,0 +1,138 @@

[ ... ]

> +/// Revocable access to the [`NovaCoreApi`] of one GPU.
> +#[pin_data]
> +pub(crate) struct GpuGate {
> +    #[pin]
> +    srcu: Srcu,
> +    /// Whether `api` may still be dereferenced.
> +    alive: AtomicFlag,
> +    /// The API of the GPU this gate guards.
> +    ///
> +    /// `'static` is a placeholder. The pointer really stops being valid=
 when
> +    /// the device unbinds, which no Rust lifetime can describe. Giving =
this
> +    /// struct an actual lifetime parameter would spread it to the open =
files,
> +    /// and `MiscDevice::File` requires `'static`.
> +    ///
> +    /// `alive` says whether the pointer may still be used, and `with_gp=
u`
> +    /// lends it out for a single call so that the placeholder lifetime
> +    /// cannot escape.
> +    api: *const NovaCoreApi<'static>,
> +}
> +
> +// SAFETY: `api` is only ever turned into a shared reference, `NovaCoreA=
pi` is
> +// `Sync`, and the other fields are `Sync` too, so a `GpuGate` may be us=
ed from
> +// any thread.
> +unsafe impl Send for GpuGate {}
> +// SAFETY: As above.
> +unsafe impl Sync for GpuGate {}

[Severity: Low]
Should this sleepable revocable gate live in rust/kernel/ instead of as
driver-local unsafe code in nova-core?

GpuGate combines Srcu, AtomicFlag, raw-pointer lifetime erasure, and
unchecked Send/Sync impls with no compile-time Sync bound on NovaCoreApi.
Other Rust character device drivers need this same pattern, which belongs
alongside Revocable<T> and DevresLt<F: ForLt> in rust/kernel/.

The self-referential pointer to NovaCore.api is also avoidable since
NovaCoreDriver::probe() already constructs NovaCoreApi by value for
auxiliary::Registration.  Owning the value in a generic SRCU revocable
type in rust/kernel/ would drop the raw pointer and enforce Send/Sync.

[ ... ]

> +    pub(crate) fn with_gpu(
> +        &self,
> +        f: impl FnOnce(&NovaCoreApi<'_>) -> Result<KVec<u8>>,
> +    ) -> Result<KVec<u8>> {

[Severity: Low]
Can with_gpu() return a generic Result<R> instead of hardcoding
Result<KVec<u8>>?

NovaCoreApi methods return other types such as Result<u64> from
bar1_size() and GSP continuation payloads use KVVec<u8>, so callers
needing anything else cannot reuse with_gpu().

Making it with_gpu<R>(&self, f: impl FnOnce(&NovaCoreApi<'_>) -> Result<R>)
matches NovaCoreApiHandle::with<R>() in drivers/gpu/nova-core/api.rs and
preserves higher-ranked lifetime soundness.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214232400.2459=
837-1-ttabi@nvidia.com?part=3D3
