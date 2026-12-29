cask "evolutivex-voice-interconnector" do
  version "1.0.0"
  sha256 "eda84779c07a3dcbf3457318efa479ad71dda452a00879f03078d1d68ab72c48"

  url "https://github.com/EvolutiveX/Voice-InterConnector/releases/download/v#{version}/evolutivex-voice-interconnector-#{version}-arm64-macos.tar.gz"
  name "EvolutiveX Voice-InterConnector"
  desc "Voz con IA 100% local: transcripción, clonación de voz y traducción de voz a voz"
  homepage "https://github.com/EvolutiveX/Voice-InterConnector"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  binary "evolutivex-voice-interconnector"

  zap trash: [
    "~/Library/Caches/evolutivex-voice-interconnector/models",
    "~/Library/Application Support/evolutivex-voice-interconnector",
    "~/.cache/huggingface/hub/models--EvolutiveX--opus-mt-tc-big-es-en-ct2-int8",
    "~/.cache/huggingface/hub/models--EvolutiveX--opus-mt-tc-big-en-es-ct2-int8",
    "~/.cache/huggingface/hub/models--EvolutiveX--parakeet-tdt-0.6b-v3-onnx-int8",
    "~/.cache/huggingface/hub/models--EvolutiveX--dpdfnet2-48khz-hr-f16",
    "~/.cache/huggingface/hub/models--EvolutiveX--qwen3-tts-12hz-0.6b-base",
    "~/.cache/huggingface/hub/models--EvolutiveX--silero-vad-v6.3-onnx",
  ]

  caveats <<~EOS
    Los modelos de voz (traduccion, sintesis, clonado de voz, transcripcion y deteccion de voz; unos 3,7 GB)
    no vienen incluidos:
    descargalos una sola vez con:
      evolutivex-voice-interconnector setup

    Licencia: MPL-2.0. El aviso de disponibilidad del codigo fuente (MPL-2.0
    seccion 3.2) y las atribuciones de terceros viajan dentro del archivo
    instalado:
      #{staged_path}/SOURCE-OFFER.md
      #{staged_path}/THIRD-PARTY-LICENSES.md
  EOS
end
