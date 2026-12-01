Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134986;
	b=hYUYQG2fHl7DBGRjad86ohhUz+lY9smyTZdmrrmhlceRa2geCmyeXiS6W/yVRZ96u6n+
	 w7vo+R9oEHcGH6aZArnESZarFlUbRHiKuXjotKxnr1OpKy3BrZYZ1vs25qkfomiQxeqCh
	 XJ5POSaWbVz2XI/4x82KkE6lxJpLbc4kgJIeFGVA/DTf6dDlsAHlbZakOCFOzJ4qe8CyY
	 CzVianEEOa0+qQa0qXeyGd25eFOqsEL4uqXeylAcPSfIvVNbsuc6C3HWBvWtaEpzqIAOr
	 A4PB+uTs7JFEAN3fk8UDSBrXrAdwa+5biuTCSXwM6iNBwvjR2ZZ66EUcTBjWkYMJgcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134986;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:From:Subject:Cc:References:
	 In-Reply-To;
	bh=8COV4fdRES6x85LLbxi5QIdFmPRhyEU2oaCFQ8LUWDQ=;
	b=Dgi0GF080qkw+eeA749JGMJZcaxwKHL+pEgIRSFNKtf1vL/dDgXrDVhTHCtirB1s5H9m
	 VyfKRPP4KZqPSqxGmyWpn1SifVyNWf7H4kW6bUTp6DySrfCgwVGgJgOPGk4shiEgPVXfH
	 ndBiatT4ffpxJzm3lRlUEPR7ImOSJgdQfrISCIb2i37OKvzd3adCWBfN3f1KgoCFHktb0
	 UVvGJN7bQUOPOU4lKRUJgUutXRDOkZHwXf6IJOvm1g+8fGBr41CEJR7oDkhqROBuK5mkC
	 FtdGdRBrq9xz5NBCWcupYiE3K2cgnzgO7o0T55XPeln9KTyjC8TxCtwNkmupj5os28g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdSQlj68;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF9C606A32C;
	Tue,  1 Dec 2026 14:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdSQlj68
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 755581F00893;
	Tue,  1 Dec 2026 14:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134985;
	bh=8COV4fdRES6x85LLbxi5QIdFmPRhyEU2oaCFQ8LUWDQ=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=PdSQlj68plTrdSlgppcjIbY5VPweKAzw1hzaXjZEVN8JCchJ+ZcR0VuJSkWAnGES2
	 gy5m3GB1Mgxa7MWXi6Mdfj9wsJpp4DCzhyBtXvCU8qI7SGUz0ShHErPjwPRzh26zjM
	 +YtS24V7gduot59s7SMq45XHmWZJ2VIv3x4YrRW4bsfyt1uqmjqhamq+5vD/66332y
	 gYl9OzCGQfbTxc6POUPjjozuYHftyTazt//MYm4OFaMIb88hn/Gp2VmAcA1thQrJhu
	 Stcp/ZmS60IM1YIVA3us9G3iJ7QOfiiSC9nkzq3BJOu+fGibBzHX1k0XIBeraH0PRr
	 WLcLfyh0zsqIQ==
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
Date: Tue, 01 Dec 2026 15:23:01 +0100
Message-Id: <DN9GPNMXYWZJ.1OKDW515NF4UT@kernel.org>
To: "Alexandre Courbot" <acourbot@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v4 0/6] gpu: nova-core: gsp: preparatory patches for the
 r000 firmware
Cc: "Alice Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
References: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
In-Reply-To: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>

On Tue Dec 1, 2026 at 9:15 AM CET, Alexandre Courbot wrote:
> These patches come from John's series switching nova-core to the r000
> GSP firmware [1]. They do not depend on the switch itself, and both the
> rest of the r000 work and the vGPU series build on them, so I would
> like to get them in soon.
>
> Patch 1 adds the r000 queue element header. It has no user yet and was
> previously posted on its own [2].
>
> Patch 2 moves the loading of the file referenced by a TLV into the TLV
> parser, so the r000 ucodes loader can use it.
>
> Patches 3 to 5 prepare the log buffers code for the extra buffers of
> r000, without functional change. Patch 6 adds the LIBOS3 log buffers and
> the state monitor buffer. These buffers are valid for r570, which still
> boots with them.
>
> Based on drm-rust-next.
>
> [1] https://lore.kernel.org/20260918010719.1176945-1-jhubbard@nvidia.com
> [2] https://lore.kernel.org/20261117-msgelement-v1-1-b918ffae5e7b@nvidia.=
com
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>

I left two nits, otherwise

Reviewed-by: Danilo Krummrich <dakr@kernel.org>
