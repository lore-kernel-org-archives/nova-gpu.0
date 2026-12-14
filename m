Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291320;
	b=tgWGB2CcJLrYbLwzQzr7YAENIjn+0KyTaa876XAKrRnMAyd9JfoHRuHLO92pKlNK6B29
	 nKb4fxxCLZq1TcaWNWVudJ2Qd/k9ZQtDlIYqMBn0hoTn0XoWKUf80/ru4YaT8WFp7oN25
	 FDVE+WnNnXhbS4oBJO0bLet15bh8RuTaGSHrN/cEHMCYDVxJ5kk8iYaLponk1gAKvTvMe
	 z620iSTTYMDNJDEsepdkmxUYLWF+E1qlNoeCknfKlqM4/hbAQNAeL5QLAEA3S/t5cBd/y
	 3iJAFRF6WbADSVSD9le6yJySpnnVzc8jwbpXUtAFqSBLehaWwa1Ps6v4MJ1scHInRjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CFs1JsaoSEHVWQP3GodSqjsUW0ivuvQgIBzQs00sr/8=;
	b=OB5elGSxRfQRlnyW7c4Ooe+UnlySTW/8KMJELzKm9wEPRT/714Ibnes+3Fj19DSBYkZX
	 qBmthBmFfH7a8uatYukXKA7rjFjoqkzPAMnEuwEUGWcjv+MXSaPgkLmUgwjcYU5YJynwD
	 dxPiZqovhDQ3qSao1aRk8VSntmDth2pkiB809GpxP/u9aw7SWM1i77P/uCzHbdqyZoTgp
	 VRHc5Ua9PANeQiyw+RRCVU6rpPHtNDIagSDFEGpryWeSF+lJVcPu+CO+inloUprbZ/ZGb
	 LOgozGBLeTiZjni1jb/NLOnc4SGqAyiZxqBHipNntvwvWFAbNRjzx7kRNwkq5sKHX1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCRf5uTP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F8060A5BC2
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 23:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCRf5uTP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2EDF1F0156F;
	Mon, 14 Dec 2026 23:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291320;
	bh=CFs1JsaoSEHVWQP3GodSqjsUW0ivuvQgIBzQs00sr/8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KCRf5uTPcw6xRvF/E2SRfig7Qa4IEL5wj2qAQjSMUSu7QXAk7TFsdPUxOKWCGI1wM
	 Z1Zv50n2g1gf1mlogwTLDlYVCKFaT4ZhCH2pG+VGt5r4OX+tPGbOTl00qaVlmJqdNd
	 5GkkuSJN3+4ypXGRKHmTkY2qvDU3mI3orY3hsNKSDrDT2R8zqzdmBfQNlVItGU/FR0
	 R6sFFiXhOPF3Z62GdffmIGxNG4xWcVYUcVFIijEnkBfKx3y6OVGdomoXCu+bxOlGC0
	 YaRWwp3aydeOfTCIc5YNxpGz8FKXXVSFSq3DfeQxLM7kcBhBSF22HB0Drhrr0mrYrR
	 KDU85RgbueFlQ==
Message-ID: <sashiko-outbox-269618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/4] gpu: nova-core: add a character device for each
 GPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Timur Tabi" <ttabi@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alexandre
 Courbot" <acourbot@nvidia.com>, jhubbard@nvidia.com, ecourtney@nvidia.com, nova-gpu@lists.linux.dev
In-Reply-To: <20261214232400.2459837-5-ttabi@nvidia.com>
References: <20261214232400.2459837-1-ttabi@nvidia.com>
 <20261214232400.2459837-5-ttabi@nvidia.com>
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
Date: Mon, 14 Dec 2026 23:35:19 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] gpu: nova-core: exposes /dev/nova-core<N> with undefined stub
  UAPI
- [Medium] gpu: nova-core: missing parent PCI device link in
  misc::register()
- [Medium] gpu: nova-core: NovaCoreMisc::ioctl() returns 0 instead of
  ENOTTY
- [Low] gpu: nova-core: inverted ioctl direction comment in
  NovaCoreMisc::ioctl()
--

commit 263a11fc9d2c6725af1919be057a9341ab452218
Author: Timur Tabi <ttabi@nvidia.com>

gpu: nova-core: add a character device for each GPU

This commit adds a per-GPU /dev/nova-core<N> misc character device to
nova-core with a stub ioctl handler that accesses the GPU through GpuGate.

> diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driv=
er.rs
> index 874a98acf83d4..2e85e15fff5fa 100644
> --- a/drivers/gpu/nova-core/driver.rs
> +++ b/drivers/gpu/nova-core/driver.rs
[ ... ]
> @@ -187,6 +193,12 @@ fn probe<'bound>(
>                  // and hence revoked, before anything it points at goes =
away.
>                  unsafe { GpuGateOwner::new(&*core::ptr::from_ref(api)) }?
>              },
> +
> +            _misc <- {
> +                // SAFETY: `NovaCore` is dropped when the device is unbo=
und;
> +                // i.e. `mem::forget()` is never called on it.
> +                unsafe { misc::register(id, gate.handle()) }?
> +            },
>          })
>      }
>  }

[Severity: Medium]
Should nova-core unconditionally expose /dev/nova-core<N> before a uAPI is
defined and documented?

NovaCoreDriver::probe() registers a misc device for every bound GPU, while
NovaCoreMisc::ioctl() is a wildcard stub with a TODO to forward GSP/GMCAPI
commands.  Documentation/gpu/nova/guidelines.rst requires uAPIs to be fully
documented with kernel-doc comments before exposure.

Documentation/gpu/nova/index.rst also defines nova-core as a 1st-level
abstraction layer for 2nd-level drivers rather than a direct uAPI character
device.  Exposing the node now creates premature ABI surface before the
interface and driver boundary are settled.

> diff --git a/drivers/gpu/nova-core/misc.rs b/drivers/gpu/nova-core/misc.rs
> new file mode 100644
> index 0000000000000..59eb1f171efff
> --- /dev/null
> +++ b/drivers/gpu/nova-core/misc.rs
[ ... ]
> +    fn ioctl(data: &NovaCoreMiscFile, _file: &File, cmd: u32, arg: usize=
) -> Result<isize> {
> +        // For simplicity, start by assuming it's an IOWR ioctl call.
> +        let (reader, mut writer) =3D
> +            UserSlice::new(UserPtr::from_addr(arg), _IOC_SIZE(cmd)).read=
er_writer();
> +
> +        let mut request =3D KVec::new();
> +        // Copy the request buffer from user space if IOR or IORW.  Othe=
rwise, `request` will
> +        // just be an empty buffer.
> +        if (_IOC_DIR(cmd) & uapi::_IOC_WRITE) !=3D 0 {
> +            reader.read_all(&mut request, GFP_KERNEL)?;
> +        }

[Severity: Low]
This comment says "IOR or IORW", which contradicts the _IOC_WRITE check
below it.  _IOC_WRITE corresponds to IOW or IOWR (with _IOC_READ used later
for copying replies back to userspace).

[ ... ]

> +            #[expect(clippy::match_single_binding)]
> +            match cmd {
> +                // TODO: Add a method to NovaCoreApi to make standard
> +                // GMCAPI calls.  For example:
> +                //
> +                //     NOVA_CORE_IOCTL_FOO =3D> {
> +                //         let reply =3D api.cmdq().send_gmc_command(
> +                //             Foo::new(&request)?,
> +                //             |_event| Ok(()),
> +                //         )?;
> +                //
> +                //         reply.into_bytes()
> +                //     }
> +                //
> +                _ =3D> {
> +                    // Echo the request back in the meantime.
> +                    let mut reply =3D KVec::new();
> +                    reply.extend_from_slice(&request, GFP_KERNEL)?;
> +                    Ok(reply)
> +                }
> +            }
> +        })?;
> +
> +        // If there is a reply, write it back, but only if we're suppose=
d to.
> +        if !reply.is_empty() && ((_IOC_DIR(cmd) & uapi::_IOC_READ) !=3D =
0) {
> +            writer.write_slice(&reply)?;
> +        }
> +
> +        Ok(0)
> +    }

[Severity: Medium]
Should unrecognized ioctl commands return Err(ENOTTY) instead of Ok(0)?

Because the wildcard arm succeeds for every command, probes like isatty()
(TCGETS) return 0 and falsely treat /dev/nova-core<N> as a TTY with an
uninitialized struct termios.  Read-only _IOR commands also skip
writer.write_slice() and return Ok(0) with an uninitialized output buffer.

Before cmd is validated, reader.read_all() also allocates a KVec and copies
up to _IOC_SIZE(cmd) bytes from arg whenever _IOC_WRITE is set (and echoes
it back on _IOC_READ, which is undisclosed in the commit message).
Validating cmd first and returning Err(ENOTTY) for unknown ones fixes this.

[ ... ]

> +pub(crate) unsafe fn register(
> +    index: u32,
> +    gate: Arc<GpuGate>,
> +) -> Result<impl PinInit<MiscDeviceRegistration<NovaCoreMisc>, Error>> {
> +    let options =3D MiscDeviceOptions::new_indexed(c"nova-core", index)?;

[Severity: Medium]
Does misc::register() leave the misc device without a parent PCI device link
in sysfs?

MiscDeviceOptions::to_raw() leaves miscdevice.parent as NULL, so
misc_register() creates /sys/class/misc/nova-core<N> under
/sys/devices/virtual/misc/ with no device symlink to the PCI GPU.

Because DEVICE_ID_COUNTER is incremented at probe entry before probe can
fail and is never recycled across unbind/rebind, userspace and udev cannot
reliably map /dev/nova-core<N> to a GPU on multi-GPU systems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214232400.2459=
837-1-ttabi@nvidia.com?part=3D4
