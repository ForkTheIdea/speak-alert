# Speak Alert

*Why am I saying my half of this conversation out loud and reading yours?*

That was one of my first thoughts on the [Skydive](https://openai.com/index/meet-skydive/) trial. So I asked it to find a way to talk back.

It made a two-step shortcut on my Mac. Setup took about 47 seconds. A few minutes later I was asking why it was still quiet.

## What I wanted to hear

I went back to watching a video about GitHub projects. Say I ask which ones run offline. This is about as much as I need to hear.

Try this in Terminal on a Mac.

```sh
say "Only the third one runs offline."
```

[Listen in your browser or try your own sentence](https://forktheidea.github.io/speak-alert/)

A ping means I still have to pause the video and look. With that one sentence, I can keep watching until they get to number three.

## Try it on your Mac

Open **Shortcuts**, create a shortcut called **Speak Alert** and add two actions.

1. Add [Ask for Input](https://support.apple.com/guide/shortcuts-mac/use-the-ask-for-input-action-apd68b5c9161/mac) and set the input type to **Text**.
2. Add **Speak Text**. The blue variable next to **Speak** should say **Ask for Input**.

Press **Run**, type a sentence and choose **Done**. Your Mac should read it back.

![Sketch of the two Shortcuts actions. A blue arrow points to the blank text box and asks how to get the reply in there.](docs/speak-alert.png)

That box is the part I’m still working on. The shortcut can read whatever goes in it. It can’t go and get Skydive’s answer on its own.

<details>
<summary>Want to ask Skydive to build it?</summary>

Here’s a prompt you can try, based on that afternoon’s experiment.

> In Apple Shortcuts, create a shortcut called Speak Alert. If one already exists, show it to me and stop. Add Ask for Input set to Text, then Speak Text using the answer from the first action. Run it once. Enter “Only the third one runs offline.” and choose Done. If you can’t enter the text, leave the prompt open for me.

</details>

<details>
<summary>Run it with a keyboard shortcut or from Terminal</summary>

In **Shortcut Details**, [add a keyboard shortcut](https://support.apple.com/guide/shortcuts-mac/run-a-shortcut-from-another-app-apd163eb9f95/mac) using an unused key combination. Or [run it from Terminal](https://support.apple.com/guide/shortcuts-mac/run-shortcuts-from-the-command-line-apd455c82f02/mac).

```sh
shortcuts run "Speak Alert"
```

Both ways still open the text box.

</details>

## If you already have the words

I added [speak-alert.sh](speak-alert.sh) so another tool can pass a sentence straight to the Mac’s `say` command. This is separate from the shortcut. It only reads what you give it.

Open the script, choose **Download raw file**, then open Terminal in the folder where you saved it.

```sh
sh speak-alert.sh "The draft is ready."
printf '%s\n' "Only the third one runs offline." | sh speak-alert.sh
```

To save the audio instead of playing it, pick a new filename.

```sh
sh speak-alert.sh -o example.aiff "The draft is ready."
```

The [browser example](docs/index.html) uses a local English voice when available. You can download that file and open it offline. Neither the page nor the script connects to your Skydive chat. Use made-up text if other people can hear your speakers.

## The bit I’d love a hand with

I figure it’s only a matter of time before OpenAI adds spoken replies. I just wanted one that afternoon. What still gets me is that I asked for a voice and Skydive thought of Apple Shortcuts.

Here’s a way to test the missing step. With Speak Alert set up, give Skydive this little job.

> The first draft says “Please send the proof by Friday.” The revision says “Please send the proof by Wednesday.”
>
> Compare the deadlines. If the day changed, run Speak Alert, enter one sentence saying what changed, and choose Done. Leave the details on screen.

Can you hear *“The deadline moved from Friday to Wednesday”* without filling in the box yourself?

If you get that working reliably, I’d love to know what you tried.
