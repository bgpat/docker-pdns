#!/usr/bin/env python3

import os
import subprocess
import sys
import unittest

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CONFIG_PY = os.path.join(REPO_ROOT, "config.py")


class ConfigPyTest(unittest.TestCase):
    def _run_config(self, env):
        merged = os.environ.copy()
        merged.update(env)
        result = subprocess.run(
            [sys.executable, CONFIG_PY],
            env=merged,
            capture_output=True,
            text=True,
            check=True,
        )
        return result.stdout

    def test_gmysql_launch_webserver_from_env(self):
        stdout = self._run_config(
            {
                "GMYSQL_HOST": "db",
                "LAUNCH": "gmysql",
                "WEBSERVER": "yes",
            }
        )
        self.assertIn("gmysql-host=db", stdout)
        self.assertIn("launch=gmysql", stdout)
        self.assertIn("webserver=yes", stdout)

    def test_allow_8bit_dns_special_env_key(self):
        stdout = self._run_config({"ALLOW_8BIT_DNS": "yes"})
        self.assertIn("8bit-dns=yes", stdout)


if __name__ == "__main__":
    unittest.main()