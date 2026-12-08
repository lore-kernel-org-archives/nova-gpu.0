Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692820;
	b=NonmE9saOXBwsJMb78JXDbmycmVq2ouN4djTWI6d+UHNDUcJv+XhMDR4YB4/SJziZIOU
	 Zi5FTeI+d0Z2JxK4dUhq+vSdEScQC5KCzC0y2ixuURaVxpD8YRGC9jKhje4AT5uzWQ+y/
	 VTwKCQO9LtCJYDzN0LnlQ5IElCpIgYljIjhFIXxPHjQU+TDPfLLSImnH1eNx5G8l5AodD
	 N1NF0HBrMuTXYgRdVLc62lQgkpyEwHhzHwSUyFGodYrDsVXmu6lZUpUIk9peam8nRy0oA
	 epRPyKpb9DpJxuK+Ue3uoeNOo73ytadG62LvVKfmtWWtCHyErNPJ3EYdOUC6hiLCtvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yqjfGz7nRZo3505wvqdj1q+/YClXCksyHVlXn2mmBJQ=;
	b=rXjJkuhRDp4TkIfbK3JKv5rxkxX/wpaOe3ZBY0O0bgwTgvGFVjMlvZJc5wZUdE1XAPUZ
	 x0KV9vmfmYfFKi14Vh0k3+lQKLTxl2RX02m6NivhAi0uEkNTkK0xvuSxYKIVXUAeWaEoc
	 M0cerXpyVO2nylSteMvyV855a6cuTQmB1FZKhbO01ZmDPOQpIr2IlizGiFWLP3FoUvaJE
	 mzz2lSi6rHxukwvnfC1GOwY9jgDwunTobc9GK2SyChTlqJ/q6SemnwhPVFYqNEY81axrX
	 SZTUour5dr5RDc8dMU7OspHohtW3Um73ftl/BVRgcsj4YO2B9v1KxCzW4Gg+VtOP6Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgNIeLEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE40606A31D
	for <nova-gpu@lists.linux.dev>; Tue,  8 Dec 2026 01:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgNIeLEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13EB11F00936;
	Tue,  8 Dec 2026 01:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692820;
	bh=yqjfGz7nRZo3505wvqdj1q+/YClXCksyHVlXn2mmBJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YgNIeLEhxGUZx6mq+4J2ylOu15DngPlnMirvuVGU1LHtOPCo0kY5YKNh2KkAKH9Ri
	 MIJTU8Fw43i1cVqZwxrJuTeDFHNsmMFBZ9oxKw9rqZk+8RG2PWsujxGuwZhH+ASRP8
	 Ba75VdV7PC8k7Yj2HUSOl+3xicQysvQ9FgURii6k9Z1FtguG78SBtXaTjVyqLWfbz6
	 oWynD6rscRFvB4voXvKHdiOfwU3UOA5+8KIXqAPcAUdGi15Z+NymxVJvtfhec97+dq
	 V8nNRo/R6AcDf+1KYx9x4RnQDdw00wzNdVtpIrA8rbAKtPyzKmAgi3yaRavM2vhPq6
	 fBidfbOuISvZA==
From: Danilo Krummrich <dakr@kernel.org>
To: Dave Airlie <airlied@redhat.com>
Cc: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	nova-gpu@lists.linux.dev
Subject: Re: (subset) [PATCH v5 0/3] nova/nouveau: add configs/module options to control binding behaviour
Date: Tue,  8 Dec 2026 02:20:15 +0100
Message-ID: <20261208012015.581790-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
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

On Mon, 07 Dec 2026 10:56:16 +1000, Dave Airlie wrote:
> [PATCH v5 0/3] nova/nouveau: add configs/module options to control binding behaviour

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[2/3] drm/nouveau: leave GSP-capable GPUs to nova-core when requested
      commit: 8a855474bcd3

      [ Clarify that overriding the default driver at boot requires setting
        both nouveau.bind_gsp and nova-core.bind_gsp. - Danilo ]

[3/3] nova-core: only bind to GPUs when explicitly requested
      commit: a4c8dd96fdb1

      [ Clarify that nova-core.bind_gsp does not override Nouveau's binding
        policy and document both parameters needed to switch drivers.
        - Danilo ]

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
