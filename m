Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134940;
	b=2jylWn/LLjzdoH51OyoSn+vMOK3JLWa5n1KlpXZrPlnEbnD6VT6JTI1yBKSrXdqGrU0w
	 eZ1Lb8Moq4nNHu4BuxA0S44eAaBAmrGe3POLWkUJO381OBCShZYpRmGgvMgXDSL7xEJob
	 Nu/lj84ZNISTawVd9YUDV0lOMOPz4NJN2eChBOa5nUi/BSuRvGA0WcWbImVaQOGNigf5P
	 1i55yNR9A8xmNgEbXUgIBo4ohvQnjAmFCiAXfNb3FCpO07UVkE1BXgOINi62YNpkzFQap
	 dGCq0OCfCAHKSQULdnGkTe/bVWkYuNnMANJi3RJMQbG8fV+bcFC5iJpSDca0TkKP4og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134940;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=WsRwamN/CUptz2F+2P7sj6AMuzSUXTffitNCFMShC9Q=;
	b=AMHifGmEo7zlK05YZKtl3RTuotMDa8JWnEVtorm8IHPfIvkrXIouZi8sIigaqPgr+w7J
	 NhFHOLxv0nS2en4LFb+Y3eF48U+AOfkmcSSXGAm4bJ/BcPinswe2nIV0jdi7Qy8/G8eww
	 unmub3UYGv822oJ1Ov6WOPjt+6lRgFiuwYYOdxkIdqLs3yEiyJw7nvJtW8SfsXYxt0QZN
	 GfhmuVKNfudwHKRqFw6+f6fzrpAyh8+zIGK23P1ZdRKe8HLk2ByORTEKJS6RmXR+kzdGp
	 nkC/nHH7EaySRZkDZorgljRK92KwAN/hLePg4U8FwlPfPjRit8koH22z21HWtNlvDXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8fyEdCK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05EB4606A684;
	Tue,  1 Dec 2026 14:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8fyEdCK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840E31F000C1;
	Tue,  1 Dec 2026 14:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134939;
	bh=WsRwamN/CUptz2F+2P7sj6AMuzSUXTffitNCFMShC9Q=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=D8fyEdCKs+s6GZUNT8vrJDHHdS4ddPzp5tlM6qFXdhTBjxCI3ZGf7u9qyuQUOnmon
	 Hu+wO60czPZQsYNwry/lFtpRZL9MfVx2pHfRrWEt2P02NgqI5iWEkPZJrFkBFzqNQv
	 KuTzUS1hHkl0z3H1M1sH+DEaFMgZPf5G+Ytjf9al70uA4VTtTJpbjy65wCSzXy7t/r
	 OGXXU5/LM1Y8uv/X5uhdKP771aC3kT8XAtuwFUfGEeM8m3PcGqBweXzT8+GfKmTiGU
	 1LIMD3dsjeip8IoJpkrE/j1guHt9AHmifDrZeW+PJZgAZzpVtkOj8n8GpXWbc42UkW
	 B3VWnrQb2iLfA==
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:22:16 +0100
Message-Id: <DN9GP2K1ETF3.1M0LPHV0Q5LXV@kernel.org>
Subject: Re: [PATCH v4 3/6] gpu: nova-core: gsp: logbuffer: add
 LogBuffers::init_arguments()
Cc: "Alice Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
To: "Alexandre Courbot" <acourbot@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
 <20261201-nova-r000-staging-v4-3-de45770a47a1@nvidia.com>
In-Reply-To: <20261201-nova-r000-staging-v4-3-de45770a47a1@nvidia.com>

On Tue Dec 1, 2026 at 9:15 AM CET, Alexandre Courbot wrote:
> +/// Writer for the `LibosMemoryRegionInitArgument` array passed to the G=
SP bootloader.
> +struct LibosInitArgs<'a> {
> +    buf: CoherentBox<'a, [LibosMemoryRegionInitArgument]>,
> +    len: usize,
> +}
> +
> +impl<'a> LibosInitArgs<'a> {
> +    /// Allocates a zeroed `LibosMemoryRegionInitArgument` array for `de=
v`.
> +    fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
> +        Ok(Self {
> +            buf: CoherentBox::zeroed_slice(
> +                dev,
> +                GSP_PAGE_SIZE / size_of::<LibosMemoryRegionInitArgument>=
(),
> +                GFP_KERNEL,
> +            )?,
> +            len: 0,
> +        })
> +    }
> +
> +    /// Appends an entry to the array.
> +    fn push(&mut self, arg: impl Init<LibosMemoryRegionInitArgument>) ->=
 Result {
> +        self.buf.init_at(self.len, arg)?;
> +        self.len +=3D 1;
> +        Ok(())
> +    }
> +
> +    /// Consumes the writer and returns the underlying coherent DMA allo=
cation.
> +    fn finish(self) -> Coherent<'a, [LibosMemoryRegionInitArgument]> {
> +        self.buf.into()
> +    }
> +}

NIT: Should this be named LibosBuilder instead? Or since it's not exactly t=
he
builder pattern maybe just LibosWriter?
