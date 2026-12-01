Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152798;
	b=RcUlnINswfXVva+ANwtyL+bOoGK9xENtjDZXzoV4zVbsmAR/2S2/lnTksON/BeY90oXE
	 42WVLb8YLtH8eMOVNmCp316+OnNPIK0lNTM49E5uB27BB6R+0BFGXhraoPqh+w709qbsL
	 ID3RQvI71Wmhte7NI8CDihadgHcFL6nsgPxCxpLO3vmUnx8BYVWbo+ZCDC7ovEEmMGPHU
	 HA2MGloB+VZHV9ZnZu8dkO429Gr7ioWA3V1YrEERKZz6ODySy4tyClakIGXipU0xWLQOv
	 8GZYT/GeYm5lYSfoUnlM9PFN/WNNDrEPe//fhd3FHfLliUqsKgXxp86xopXyKU91Grg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FDMyzBPw6Z6tSyOxXANXQlQh3k5S0mO+rwUAmjyx5mQ=;
	b=Uk8XcGXA2+rvd5LhE/7AKQTF+mWfdlYQ5ZkLirRa0HysPUOcYt8Chdf/LxE3bApS/vxG
	 QZIbruuowjjA2fORdL1WZpfWp/yLVytAXdu9PaPNVwXIpiCQRfmHfrBKkXDJm9vIPsFNO
	 yvrv7VUDB1ZbBWySA7jIJiY2IAW9mWFgRZAQNHux5XbnHPBMmj4+Sbdq2EXtFcbeET9Uj
	 SFsFHYRI5KLi+QA9Yvm7Lr1wJBi8bhhX5ZGx08PY+w3BHicM3IQJBU7CR1Ua9h0XiN5x9
	 wXJGXcFzVOHhch17ZEJUdrIkgFf7XIwxuRJgQcvQ40xWiFnaCMbkLr/WkMk8Jd2eQbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVKiSKMo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583A2606A31A;
	Tue,  1 Dec 2026 19:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVKiSKMo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C56291F000C1;
	Tue,  1 Dec 2026 19:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152797;
	bh=FDMyzBPw6Z6tSyOxXANXQlQh3k5S0mO+rwUAmjyx5mQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LVKiSKMoAuj8onxaRLG7Dr1qBjT60jDlexsX1fINdlMsu7iBen7x4tcNuZ/iv1ykp
	 n82DcbOEEWTY0TJVh6FTuCsfw424xNn9yo5SlpXdIUC9yFTAUW0IhxUKNaNLdZu8lZ
	 UJMHUiwem/VNTFgRbj/2B/NEt0se5XJ5ibvOub/swbRPjMUpCTalWox2NFdEoAcB5j
	 rMNeGF1Sel3hWQm0omyloETu3SUSwZpth3QVkdOTOrlrJh8Hyf95mFn9OOWQDbxlca
	 GBU0nZFbsx5usumurVN8DQ0Pg7AlhSzLHYDc7g+aT4cmjH0VKTQYgNvfB1ljlTTnlU
	 FV4FF4vSK2xAQ==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: acourbot@nvidia.com,
	aliceryhl@google.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	lossin@kernel.org,
	gary@garyguo.net,
	ecourtney@nvidia.com,
	jhubbard@nvidia.com,
	nova-gpu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] gpu: nova-core: prepare GpuMm for shared access
Date: Tue,  1 Dec 2026 20:19:52 +0100
Message-ID: <20261201191952.1452375-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126213652.3716162-1-dakr@kernel.org>
References: <20261126213652.3716162-1-dakr@kernel.org>
X-Patch-Reply: applied
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 26 Nov 2026 22:36:01 +0100, Danilo Krummrich wrote:
> [PATCH 0/4] gpu: nova-core: prepare GpuMm for shared access

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/4] gpu: nova-core: mm: serialize PRAMIN access
      commit: 7ababc20f587

      [ Update the PRAMIN comments to refer to lock release and explain the
        rationale behind the existing restriction on reclaimable allocations.
        - Danilo ]

[2/4] gpu: nova-core: mm: use shared references to GpuMm
      commit: e12d79a3482e
[3/4] gpu: nova-core: mm: initialize GpuMm in place
      commit: 6065956b4e47
[4/4] gpu: nova-core: mm: remove SharedPramin
      commit: 73a8f8366b23

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
