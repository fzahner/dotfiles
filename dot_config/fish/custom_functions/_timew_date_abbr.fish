function _timew_date_abbr --description 'Expand yT/tT (yesterday/today) to the real date in timew args'
    set -l token $argv[1]
    if string match -q 'yT*' -- $token
        string replace -r '^yT' (date -d yesterday +%Y-%m-%d)T -- $token
    else
        string replace -r '^tT' (date +%Y-%m-%d)T -- $token
    end
end
