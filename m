Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468219;
	b=EYCXKgZ+GSoImFbwexGzGfA88/VQik6tAVLqxVLJKqDKsTemsTQvOCAdaJcUBZv3+a/7
	 8mMvceiyfjNpJI4RRPJSA7XJJ3UoH6ZTclIarR+oQs17m8HHfpuwGNrkZYPNA8ZGtgLmF
	 a8jANafRT0+AW/LMjQnpS/K9X4HllxqxjncwmXnR8wlT0rtdUDSnaC4LSzhH2NDzv6GOX
	 0G28yIuRnD6vDUZdudztgWwVnV0IcHP+tVrhyCXouHmpwJ+DbvP5aKd19y2MkEdWU9p7m
	 0Z7460GoEcN7xeZxigcV+XWxfcHGeKoZm4yDQNRLpAtniu9GpOeNwfFoOZGYkJYVj5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LdQsdReSQQ3TGjPP3bwemwlL7rhIExZ4lYM4eh2E7FA=;
	b=gD4f/4e84rfhKhTbzeRWpYxtNAxY6oR13vLqC2OqcfREoV9l1aNdz7IjDvpvYadE59Gj
	 m6wP3E8vChZbRoTPHYxKVfNNZBsKP4Bo8LsC/eXUUQB0ERwDaq0CFb0jyNjIk7zAgmW6h
	 naaCzThLzdxRe5qC22X2Nw+WqZuQhFNrHk862Pxq1gu0532yYue5n6UKH4Pvpb29Eb0P6
	 RE7pzu2ULmcstfLRp1SUH0KyTHvzglqS69OXAroY0zbVpX6K4A4Q1lmO2aJK5j1NwDxA5
	 enT5UvPuXtvZ+WOM5k3zD82anj/ltOqOI4G/Soe30g48s9xP3GiB/Ki3XG00n9D8oRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2ajA7iV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333CC606A697
	for <nova-gpu@lists.linux.dev>; Mon, 28 Dec 2026 14:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2ajA7iV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572E51F000D9;
	Mon, 28 Dec 2026 14:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468218;
	bh=LdQsdReSQQ3TGjPP3bwemwlL7rhIExZ4lYM4eh2E7FA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z2ajA7iVYb+cOTvyAYki7nt2FI+W4bJEbx4jmocaS113o737vOxmn24W10tKmOF7A
	 jKfhJXaqvND8UyQLuRqqQJLtBIasemYzpPwm6wIgQjagmuP6bXMBsR67yybZqX358h
	 H42E25yIflH57k0mKrmqhb9m4Ec36f5PkgL4X91Ovof/ZZ6ZvYqJ8xRPO037+yuQ7Y
	 /w5NYAUbKGLU8ZYMOgdwB8/ARTRj5B2oJMJiLbFFEgXYGld8joQ154/tKyyxXqFxxi
	 y6FQCekg/Nm+lp6oR8qWwAwK8fUy9RZqYUcT8RQcJoY0mggYBie7ZOJP+TdybxfUeu
	 g+DG902ikxZxA==
Message-ID: <sashiko-outbox-290530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] gpu: nova-core: fsp: separate command status from
 transport errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
In-Reply-To: <20261228-gb-clk-boost-v1-3-d420211c3024@nvidia.com>
References: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
 <20261228-gb-clk-boost-v1-3-d420211c3024@nvidia.com>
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
Date: Mon, 28 Dec 2026 14:30:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu: nova-core: send_sync_fsp() doc comment contradicts error
  handling
--

commit 1b9dd1228c270790686d46c31613d66fe52cf6f0
Author: Alexandre Courbot <acourbot@nvidia.com>

gpu: nova-core: fsp: separate command status from transport errors

This commit splits Fsp::send_sync_fsp() into send_sync_fsp_status(), which
returns the FSP command error code in an inner Result separate from
transport and malformed-response errors, and a send_sync_fsp() wrapper
that logs and converts command errors to EIO.

> diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
> index 44cac2013ad35..ecc45cffb3de5 100644
> --- a/drivers/gpu/nova-core/fsp.rs
> +++ b/drivers/gpu/nova-core/fsp.rs

[ ... ]

> @@ -475,16 +481,29 @@ fn send_sync_fsp<M>(&mut self, dev: &device::Device=
, msg: &M) -> Result<KVec<u8>
>          }
> =20
>          if error_code !=3D 0 {
> +            return Ok(Err(error_code));
> +        }
> +
> +        Ok(Ok(response_buf))
> +    }
> +
> +    /// Sends a message to FSP and waits for the response.
> +    ///
> +    /// Returns the full response buffer on success. Transport errors ar=
e logged and folded into
> +    /// `EIO`.
> +    fn send_sync_fsp<M>(&mut self, dev: &device::Device, msg: &M) -> Res=
ult<KVec<u8>>
> +    where
> +        M: MessageToFsp,
> +    {
> +        self.send_sync_fsp_status(dev, msg)?.map_err(|error_code| {
>              dev_err!(
>                  dev,
>                  "NVDM command {:?} failed with error {:#x}\n",
>                  M::NVDM_TYPE,
>                  error_code
>              );
> -            return Err(EIO);
> -        }
> -
> -        Ok(response_buf)
> +            EIO
> +        })
>      }

[Severity: Low]
Should this doc comment say FSP command errors rather than transport
errors?  send_sync_fsp() propagates transport errors from
send_sync_fsp_status() unchanged via ?, while map_err() logs and folds
only the inner FSP command error code into EIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-gb-clk-boo=
st-v1-0-d420211c3024@nvidia.com?part=3D3
